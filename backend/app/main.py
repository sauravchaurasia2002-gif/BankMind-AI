
from contextlib import asynccontextmanager

from fastapi import FastAPI

from app.core.config import settings
from app.routers import (
    health,
    dashboard,
    reports,
    loan_reports,
    ai_assistant
)
from app.agents.mcp_banking_agent import build_mcp_banking_agent

from app.routers import (
    health,
    dashboard,
    reports,
    loan_reports,
    ai_assistant,
    auth
)


# -------------------------------------------------
# APPLICATION LIFESPAN
# -------------------------------------------------

@asynccontextmanager
async def lifespan(app: FastAPI):

    print("\nStarting BankMind AI Backend...")
    print("-----------------------------------")

    # Initialize the MCP-powered LangGraph agent once
    print("Initializing MCP-powered banking agent...")

    app.state.mcp_banking_agent = (
        await build_mcp_banking_agent()
    )

    print("MCP banking agent initialized successfully!")

    yield

    # Application shutdown
    print("\nShutting down BankMind AI Backend...")


# -------------------------------------------------
# CREATE FASTAPI APPLICATION
# -------------------------------------------------

app = FastAPI(
    title=settings.APP_NAME,
    description=(
        "BankMind AI - Agentic Banking Intelligence "
        "and Decision Support Platform"
    ),
    version="1.0.0",
    lifespan=lifespan
)


# -------------------------------------------------
# REGISTER API ROUTERS
# -------------------------------------------------

app.include_router(health.router)
app.include_router(dashboard.router)
app.include_router(reports.router)
app.include_router(loan_reports.router)
app.include_router(ai_assistant.router)
app.include_router(auth.router)


# -------------------------------------------------
# ROOT ENDPOINT
# -------------------------------------------------

@app.get("/", tags=["General"])
def root():

    return {
        "message": "Welcome to BankMind AI Backend",
        "application": settings.APP_NAME,
        "status": "running",
        "version": "1.0.0"
    }
