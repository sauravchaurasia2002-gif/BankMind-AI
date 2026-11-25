# BankMind AI
## Agentic Banking Intelligence & Decision Support Platform

BankMind AI is an educational banking intelligence application that combines a Streamlit interface, a FastAPI backend, a MySQL database, an LLM-powered banking assistant, retrieval-augmented generation (RAG), and Model Context Protocol (MCP) tools.

> **Important:** This project uses synthetic/demo banking data and illustrative policy PDFs. It is intended for learning, demonstration, and interview discussion. It is not a production banking system and must not be used to make real lending, compliance, fraud, or customer decisions.

---

## 1. Project Overview

BankMind AI helps bank employees explore banking information through dashboards, reports, and a conversational AI assistant.

### Main capabilities

- Banking overview dashboard
- Cash inflow and outflow report
- Debit and credit transaction report
- Loan portfolio summary
- Loan repayment and overdue installment summary
- Employee login using JWT authentication
- Role-based access control (RBAC) for bank employees, managers, and system administrators
- AI assistant for banking questions
- RAG-based retrieval from sample banking policy documents
- LangChain and LangGraph-based agent workflow
- MCP server/client integration for banking tools
- Audit log records, including employee login events

The exact availability of each operation depends on the current backend routes and the role assigned to the authenticated user.

---

## 2. Technology Stack

| Layer | Technologies |
|---|---|
| Frontend | Python, Streamlit |
| Backend API | Python, FastAPI |
| Database | MySQL |
| ORM | SQLAlchemy |
| Authentication | JWT, password hashing, OAuth2 password form |
| LLM | OpenAI API |
| Agent orchestration | LangChain, LangGraph |
| Retrieval augmented generation | Document loading, text splitting, embeddings |
| Vector database | ChromaDB |
| Tool integration | Model Context Protocol (MCP) |
| API testing | FastAPI Swagger UI |
| Development environment | Python 3.11, PyCharm, Windows |

---

## 3. High-Level Architecture

```mermaid
flowchart TD
    U[Bank Employee / Manager / Admin] --> UI[Streamlit Frontend]
    UI -->|HTTP requests + Bearer JWT| API[FastAPI Backend]

    API --> AUTH[Authentication and RBAC]
    API --> DB[(MySQL Database)]
    API --> REPORTS[Dashboard and Report Services]
    API --> AGENT[LangGraph Banking Agent]

    AGENT --> LLM[OpenAI LLM]
    AGENT --> MCP[MCP Client]
    MCP --> TOOLS[Banking MCP Tools]
    TOOLS --> DB

    AGENT --> RAG[RAG Retrieval]
    RAG --> CHROMA[(ChromaDB)]
    DOCS[Sample Banking Policy PDFs] --> INGEST[Document Ingestion]
    INGEST --> CHROMA

    API --> AUDIT[Audit Logs]
    AUDIT --> DB
```

### Request flow

1. A user opens the Streamlit application and submits login credentials.
2. FastAPI validates the credentials and returns a JWT access token.
3. Streamlit keeps the token in its session state.
4. Protected API requests include the token in the `Authorization: Bearer <token>` header.
5. FastAPI validates the token and checks the user's role where required.
6. Report endpoints query MySQL through SQLAlchemy.
7. AI questions are passed to the banking agent, which can use configured banking tools and retrieve relevant sample policy content.
8. Audit events are stored in the MySQL audit log table where implemented.

---

## 4. Repository Structure

The following structure is based on the project tree shown in the development environment. Some individual files are intentionally grouped rather than exhaustively listed.

```text
BankMind-AI/
│
├── .venv/
│
├── backend/
│   ├── app/
│   │   ├── agents/
│   │   ├── core/
│   │   ├── database/
│   │   ├── mcp_server/
│   │   ├── models/
│   │   ├── routers/
│   │   ├── schemas/
│   │   ├── services/
│   │   ├── tools/
│   │   ├── utils/
│   │   ├── __init__.py
│   │   └── main.py
│   │
│   ├── chroma_db/
│   ├── documents/
│   ├── .env
│   ├── check_db_connection.py
│   ├── requirements.txt
│   └── test_*.py
│
├── database/
│   └── seed/
│       ├── generate_*.py
│       └── seed_*.sql
│
├── frontend/
│   └── streamlit_app.py
│
├── main.py
└── requirements.txt
```

`backend/chroma_db/` contains the local ChromaDB persistence data. `backend/documents/` contains the sample documents used by the RAG workflow. The `database/seed/` folder contains scripts and SQL files for generating/loading demo data.

---

## 5. Prerequisites

Install or prepare:

- Python 3.11
- MySQL Server and MySQL Workbench
- Git (optional, for version control)
- An OpenAI API key with API access
- PyCharm or another Python IDE

Use the MySQL database name configured by the project: `bankmind_ai`.

---

## 6. Configuration and Secrets

The backend configuration is stored in `backend/.env` in the current project layout.

1. Open `backend/app/core/config.py` to identify the exact environment variable names expected by this version of the application.
2. Create or update `backend/.env` with those values.
3. Configure the MySQL connection details and OpenAI API key.
4. Never commit `.env`, API keys, database passwords, or real customer information to source control.
5. Do not paste secrets into screenshots, documentation, or public repositories.

Do not copy the development credentials in this repository into a production environment. Change all demo passwords before sharing the project with others.

---

## 7. Database Setup

1. Start MySQL Server.
2. Create the database if it does not already exist:

```sql
CREATE DATABASE IF NOT EXISTS bankmind_ai;
```

3. Configure the database connection in `backend/.env` using the variable names expected by `backend/app/core/config.py`.
4. Review the SQL seed files under `database/seed/`.
5. Run the seed scripts in the order required by their foreign-key dependencies. Use the comments in each script and the project's existing setup process.
6. Run the backend database connection check:

```powershell
python backend/check_db_connection.py
```

The project uses synthetic/demo records. Do not load this data into a real banking database.

---

## 8. Python Environment Setup

Open PowerShell or the PyCharm terminal at the project root:

```powershell
cd "D:\Python\Project 1\BankMind-AI"
```

Create a virtual environment if one does not already exist:

```powershell
python -m venv .venv
```

Activate it in PowerShell:

```powershell
.\.venv\Scripts\Activate.ps1
```

Install backend dependencies:

```powershell
python -m pip install -r backend/requirements.txt
```

Install frontend dependencies:

```powershell
python -m pip install -r requirements.txt
```

If both requirements files install overlapping packages, that is acceptable for this combined development environment. If dependency conflicts occur, use the versions specified by the project requirements files and resolve the conflict before proceeding.

---

## 9. Run the Application

Run the backend and frontend in separate terminals. Keep both terminals open.

### Terminal 1 — FastAPI backend

From the project root, activate `.venv`, then run:

```powershell
python -m uvicorn app.main:app --reload --app-dir backend
```

Backend base URL:

```text
http://127.0.0.1:8000
```

Swagger API documentation:

```text
http://127.0.0.1:8000/docs
```

### Terminal 2 — Streamlit frontend

From the project root, activate `.venv`, then run:

```powershell
python -m streamlit run frontend/streamlit_app.py
```

Streamlit URL:

```text
http://localhost:8501
```

### Startup order

1. Start MySQL.
2. Start FastAPI.
3. Confirm FastAPI has completed startup.
4. Start Streamlit.
5. Open the Streamlit URL and sign in with an active demo user.

---

## 10. Authentication and Authorization

The application uses a JWT-based login flow.

- The login endpoint accepts an email in the OAuth2 `username` field and a password in the `password` field.
- On successful authentication, the API returns an `access_token` and `token_type`.
- Streamlit stores the access token in session state.
- Protected requests send the token as a Bearer token.
- FastAPI dependencies validate the token and enforce role permissions.

### Roles used in the application

- `BANK_EMPLOYEE`
- `BANK_MANAGER`
- `SYSTEM_ADMIN`

### HTTP status meanings

| Status | Meaning |
|---|---|
| `200` | Request succeeded |
| `401` | Missing, invalid, or expired authentication |
| `403` | Authenticated user does not have permission |

The temporary `/auth/admin-test` endpoint used during RBAC verification was removed after testing.

---

## 11. Banking Reports

The implemented reporting areas include:

- Dashboard summary
- Cash flow report
- Debit and credit report
- Loan portfolio summary
- Loans by type
- Loan repayment summary
- Overdue repayment details

Date-based reports accept date filters through their API query parameters. Refer to the live Swagger documentation at `/docs` for the current request schemas and response fields.

---

## 12. AI Assistant, RAG, LangGraph and MCP

The AI assistant is designed to answer banking questions using the configured agent workflow and available banking tools.

### RAG workflow

1. Sample policy PDFs are loaded from `backend/documents/`.
2. Documents are split into smaller text chunks.
3. Embeddings are generated using the configured OpenAI embedding model.
4. Chunks and embeddings are stored in ChromaDB.
5. A user question is used to retrieve relevant document chunks.
6. Retrieved context is made available to the AI workflow to help formulate a response.

### Agent and MCP workflow

- LangChain provides LLM and tool integration.
- LangGraph orchestrates the agent workflow and state.
- The MCP client connects to the configured MCP server.
- Banking tools expose selected banking operations to the agent.
- The agent can combine tool results and retrieved policy context when responding.

### Important policy-data limitation

The policy PDFs included with this educational project are synthetic examples. Their contents are not official bank policies, legal advice, or regulatory guidance. Any policy response should be checked against authoritative documents before real-world use.

---

## 13. Testing

The backend contains multiple `test_*.py` files covering areas such as:

- SQLAlchemy models and relationships
- Authentication and JWT configuration
- Banking tools and agent state
- Agent memory and RAG integration
- Embeddings, PDF loading, text splitting and retrieval
- MCP server, client and protocol
- Audit log model

Run an individual test from the project root using the appropriate module path. For example:

```powershell
python -m pytest backend
```

If `pytest` is not installed, install it in the active virtual environment:

```powershell
python -m pip install pytest
```

Review test output and resolve failures; do not describe tests as passing unless they have been run successfully.

### Manual integration checklist

- [ ] MySQL is reachable.
- [ ] FastAPI starts successfully.
- [ ] Swagger `/docs` opens.
- [ ] Streamlit starts successfully.
- [ ] Active employee can log in and log out.
- [ ] Dashboard loads for authorized users.
- [ ] Cash flow report loads.
- [ ] Debit and credit report loads.
- [ ] Loan summary loads.
- [ ] Repayment summary loads.
- [ ] AI assistant responds to a banking question.
- [ ] Unauthenticated protected request returns `401`.
- [ ] Authenticated user without the required role receives `403`.
- [ ] Authorized role receives `200`.
- [ ] A successful employee login creates a `USER_LOGIN` audit record.

---

## 14. Security Notes

This project is a local educational demonstration, not a production banking platform.

Before any production use, a qualified team would need to implement and independently review, at minimum:

- Secret management and key rotation
- HTTPS and secure deployment configuration
- Strong password and account lifecycle policies
- Token expiration, revocation and refresh strategy
- Fine-grained authorization for every endpoint and tool
- Comprehensive audit coverage, retention and tamper protection
- Input validation, rate limiting and abuse protection
- Database backups, recovery and operational monitoring
- Privacy, compliance and security assessments
- Human review and governance for AI-generated outputs
- Controls preventing the AI agent from performing unauthorized financial actions

Never use real customer or account data in this demo environment.

---

## 15. Suggested Demo Flow

For a short project demonstration:

1. Explain the problem: banking employees need a unified way to inspect reports and ask questions about banking information.
2. Sign in as an authorized demo employee.
3. Show the banking overview dashboard.
4. Generate a cash flow report for a date range.
5. Show debit/credit and loan reports.
6. Open the AI Assistant and ask a question about the loan portfolio.
7. Ask a policy question that can be answered using the sample policy documents.
8. Explain how the agent uses LangGraph, MCP tools and RAG.
9. Demonstrate role-based access control and the `401` / `403` distinction.
10. Show a login audit record in MySQL.

Use only synthetic project data during the demonstration.

---

## 16. Troubleshooting

### `401 Unauthorized`

- Sign in again through the Streamlit login page.
- Confirm the frontend includes `Authorization: Bearer <token>` on protected requests.
- Check that the token has not expired.
- Check the backend logs for the underlying authentication error.

### `403 Forbidden`

- Confirm the user account is active.
- Confirm the user's role is permitted for the requested endpoint.
- A valid token does not automatically grant access to every endpoint.

### MySQL connection error

- Confirm MySQL Server is running.
- Verify the database name and connection values in `backend/.env`.
- Check that the configured MySQL user has access to `bankmind_ai`.

### OpenAI or AI assistant error

- Confirm the API key is configured in the backend environment.
- Check the backend logs for provider, quota, network or model errors.
- Confirm the agent and MCP server initialize successfully.
- Remember that an AI response can be incomplete or incorrect; verify important information.

### ChromaDB or retrieval error

- Confirm the sample documents exist in `backend/documents/`.
- Check that the configured ChromaDB persistence directory is writable.
- Confirm that the embedding configuration is available.
- Review backend logs for document loading or retrieval errors.

---

## 17. Project Status

The development work has included the database and ORM layer, FastAPI report APIs, Streamlit dashboard and reports, JWT authentication, RBAC verification, an AI assistant workflow, RAG with ChromaDB, MCP integration, and employee login audit logging.

The application has been manually exercised during development. Run the current code and the test suite again before presenting or distributing a release.

---

## 18. License and Use

Add a license file before publishing this repository. Until a license is selected, all rights remain with the project author. This educational demonstration should not be represented as an officially certified banking, financial, compliance, or security product.


## System Architecture

BankMind AI follows a layered architecture integrating Streamlit, FastAPI, MySQL, and an AI-powered banking agent.

### Architecture Diagram

```mermaid
flowchart TD
    U["Bank Employee / Manager / Admin"]
    UI["Streamlit Frontend"]
    API["FastAPI Backend"]
    AUTH["JWT Authentication + RBAC"]
    REPORTS["Dashboard and Report APIs"]
    DB[("MySQL Database")]
    AGENT["LangGraph Banking Agent"]
    LLM["OpenAI LLM"]
    MCP["MCP Client"]
    TOOLS["MCP Server and Banking Tools"]
    RAG["RAG Retrieval Pipeline"]
    CHROMA[("ChromaDB")]
    PDF["Sample Banking Policy PDFs"]
    AUDIT["Audit Logging"]

    U --> UI
    UI -->|"HTTP + JWT"| API
    API --> AUTH
    API --> REPORTS
    REPORTS --> DB
    API --> AGENT
    API --> AUDIT
    AUDIT --> DB
    AGENT --> LLM
    AGENT --> MCP
    MCP --> TOOLS
    TOOLS --> DB
    AGENT --> RAG
    PDF --> RAG
    RAG --> CHROMA
```

### Architecture Explanation

1. **Streamlit:** Provides the user interface for employees.
2. **FastAPI:** Handles REST APIs and business logic.
3. **MySQL:** Stores banking records and audit logs.
4. **JWT and RBAC:** Manage authentication and authorization.
5. **LangGraph:** Orchestrates the AI banking agent.
6. **OpenAI:** Provides language model capabilities.
7. **RAG and ChromaDB:** Retrieve relevant banking policy information.
8. **MCP:** Connects the AI agent with banking tools.

