
from fastapi import APIRouter, HTTPException, Request
from pydantic import BaseModel, Field

from langchain_core.messages import HumanMessage


router = APIRouter(
    prefix="/ai",
    tags=["AI Assistant"]
)


# -------------------------------------------------
# REQUEST SCHEMA
# -------------------------------------------------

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


# -------------------------------------------------
# RESPONSE SCHEMA
# -------------------------------------------------

class ChatResponse(BaseModel):

    question: str
    conversation_id: str
    answer: str
    status: str


# -------------------------------------------------
# AI CHAT ENDPOINT
# -------------------------------------------------

@router.post("/chat", response_model=ChatResponse)
async def chat_with_banking_agent(
    request: ChatRequest,
    app_request: Request
):

    try:

        # Get the agent initialized during FastAPI startup
        banking_agent = getattr(
            app_request.app.state,
            "mcp_banking_agent",
            None
        )

        if banking_agent is None:
            raise HTTPException(
                status_code=503,
                detail="The MCP banking agent is not initialized."
            )

        # Prepare employee question
        initial_state = {
            "question": request.question,
            "messages": [
                HumanMessage(content=request.question)
            ]
        }

        # Maintain conversation memory
        config = {
            "configurable": {
                "thread_id": request.conversation_id
            }
        }

        # Execute the MCP-powered agent asynchronously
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
