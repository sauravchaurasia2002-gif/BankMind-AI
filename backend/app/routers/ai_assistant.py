
from fastapi import APIRouter, HTTPException, Request, Depends
from pydantic import BaseModel, Field

from langchain_core.messages import HumanMessage

from app.core.security import get_current_user
from app.models.user import User
from app.agents.mcp_banking_agent import build_mcp_banking_agent


router = APIRouter(
    prefix="/ai",
    tags=["AI Assistant"]
)


class ChatRequest(BaseModel):

    question: str = Field(
        ...,
        min_length=3,
        max_length=2000
    )

    conversation_id: str = Field(
        ...,
        min_length=1,
        max_length=128
    )


class ChatResponse(BaseModel):

    question: str
    conversation_id: str
    answer: str
    status: str


@router.post(
    "/chat",
    response_model=ChatResponse
)
async def chat_with_banking_agent(
    request: ChatRequest,
    app_request: Request,
    current_user: User = Depends(get_current_user)
):

    try:

        # Each user has a separate agent and conversation memory.
        agents = app_request.app.state.mcp_banking_agents

        user_id = int(current_user.user_id)

        if user_id not in agents:

            agents[user_id] = await build_mcp_banking_agent(
                authenticated_user_id=user_id
            )

        banking_agent = agents[user_id]

        initial_state = {
            "question": request.question,
            "messages": [
                HumanMessage(content=request.question)
            ]
        }

        config = {
            "configurable": {
                "thread_id": (
                    f"user_{user_id}_"
                    f"{request.conversation_id}"
                )
            }
        }

        result = await banking_agent.ainvoke(
            initial_state,
            config=config
        )

        answer = result.get("answer", "")

        if not answer:
            raise HTTPException(
                status_code=500,
                detail="The AI agent did not generate a response."
            )

        return ChatResponse(
            question=request.question,
            conversation_id=request.conversation_id,
            answer=answer,
            status="success"
        )

    except HTTPException:
        raise

    except Exception as error:

        print(f"AI Assistant error: {error}")

        raise HTTPException(
            status_code=500,
            detail="An error occurred while processing the AI request."
        )
