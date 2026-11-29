# BankMind AI
## Agentic Banking Intelligence & Decision Support Platform

BankMind AI is an educational banking intelligence application combining a Streamlit frontend, FastAPI backend, MySQL database, OpenAI-powered banking assistant, retrieval-augmented generation (RAG), LangGraph agent orchestration, and Model Context Protocol (MCP) tools.

> **Important:** This project uses synthetic/demo banking data and illustrative policy PDFs. It is intended for learning, demonstration, and interview discussion. It is not a production banking system and must not be used to make real lending, compliance, fraud, or customer decisions.

---

## 1. Project Overview

BankMind AI helps authorized bank employees, branch managers, and system administrators explore banking information through dashboards, reports, and a conversational AI assistant.

### Main capabilities

- Banking overview dashboard
- Cash inflow and outflow reports
- Debit and credit transaction reports
- Loan portfolio summaries and loan-type breakdowns
- Loan repayment and overdue installment summaries
- JWT-based employee authentication
- Role-based access control (RBAC)
- Branch-scoped access for employees and managers
- System administrator access across branches
- AI assistant for banking questions
- RAG-based retrieval from sample banking policy documents
- LangChain and LangGraph agent workflow
- MCP server/client integration for banking tools
- Audit log records, including employee login events
- Docker Compose deployment for application services

### Example questions

- How many active loans are there in my branch?
- What is the total outstanding loan amount?
- Show cash inflow and outflow for a date range.
- Summarize loan repayments.
- Which loan types are present in the portfolio?
- What does the sample personal-loan policy say about minimum income?

The assistant uses banking tools for supported database questions and RAG retrieval for relevant sample policy questions. Verify important answers against the underlying report or source document.

---

## 2. Technology Stack

| Layer | Technologies |
|---|---|
| Frontend | Python, Streamlit |
| Backend API | Python, FastAPI |
| Database | MySQL 8 |
| ORM | SQLAlchemy |
| Authentication | JWT, password hashing, OAuth2 password form |
| LLM | OpenAI API |
| Agent orchestration | LangChain, LangGraph |
| Retrieval augmented generation | Document loading, text splitting, embeddings |
| Vector database | ChromaDB |
| Tool integration | Model Context Protocol (MCP) |
| API testing | FastAPI Swagger UI, Pytest |
| Containerization | Docker, Docker Compose |
| Development environment | Python 3.11, PyCharm, Windows 11 |

---

## 3. High-Level Architecture

```mermaid
flowchart TD
    U["Bank Employee / Manager / Admin"]
    UI["Streamlit Frontend"]
    API["FastAPI Backend"]
    AUTH["JWT Authentication + RBAC"]
    REPORTS["Dashboard and Report Services"]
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
    UI -->|"HTTP + Bearer JWT"| API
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

### Request flow

1. A user opens the Streamlit application and submits login credentials.
2. FastAPI validates the credentials and returns a JWT access token.
3. Streamlit stores the token in its session state.
4. Protected API requests include the token in the `Authorization: Bearer <token>` header.
5. FastAPI validates the token and applies role and branch authorization.
6. Report services query MySQL through SQLAlchemy.
7. AI questions are handled by the configured agent workflow, which can call banking tools or retrieve relevant sample policy content.
8. Audit events are written to MySQL where implemented.

### Architecture components

1. **Streamlit:** User interface for employees, managers, and administrators.
2. **FastAPI:** REST API layer and application entry point.
3. **MySQL:** Stores banking records and audit logs.
4. **JWT and RBAC:** Authenticate users and control access.
5. **Report services:** Retrieve and aggregate banking information.
6. **LangGraph:** Orchestrates the AI banking agent workflow.
7. **OpenAI:** Provides language model and embedding capabilities, according to configuration.
8. **RAG and ChromaDB:** Retrieve relevant information from indexed policy documents.
9. **MCP:** Connects the AI agent to selected banking tools.

---

## 4. Repository Structure

```text
BankMind-AI/
│
├── backend/
│   ├── app/
│   │   ├── agents/          # LangGraph agent workflows
│   │   ├── core/            # Configuration and security
│   │   ├── database/        # Database connection and initialization
│   │   ├── mcp_server/      # MCP server
│   │   ├── models/          # SQLAlchemy models
│   │   ├── routers/         # FastAPI endpoints
│   │   ├── schemas/         # Pydantic schemas
│   │   ├── services/        # Business and report services
│   │   ├── tools/           # Banking and RAG tools
│   │   └── main.py          # FastAPI application
│   │
│   ├── documents/           # Sample policy documents for RAG
│   ├── Dockerfile
│   ├── .env                 # Local secrets; do not commit
│   ├── .env.example         # Configuration template
│   └── test_*.py            # Backend tests
│
├── database/
│   ├── seed/                # Synthetic data generators and SQL seeds
│   └── backups/             # Local backups; do not commit
│
├── frontend/
│   ├── streamlit_app.py     # Streamlit application
│   └── Dockerfile
│
├── .dockerignore
├── .gitignore
├── check_local_data.py
├── docker-compose.yml
├── main.py
├── README.md
└── requirements.txt
```

Runtime data such as MySQL records and ChromaDB persistence should be kept in Docker volumes or local data directories, not committed as source code. The exact set of files may evolve.

---

## 5. Prerequisites

For local development:

- Python 3.11
- MySQL 8 and MySQL Workbench, if running MySQL outside Docker
- OpenAI API access and an API key
- Git
- PyCharm or another Python IDE

For containerized execution:

- Docker Desktop
- Docker Compose

The configured database name is `bankmind_ai`.

---

## 6. Configuration and Secrets

The backend uses environment-based configuration.

1. Use `backend/.env.example` as the template.
2. Create or update `backend/.env` with the values required by the application.
3. Configure MySQL connection details, OpenAI API key, model settings, and JWT secret.
4. Use strong, unique values for passwords and signing secrets.
5. Never commit `.env`, API keys, database passwords, JWT secrets, database backups, or real customer information.

The repository's `.gitignore` and `.dockerignore` exclude sensitive environment and backup files. Check ignore rules before committing new files.

**Never share `.env` contents in screenshots, chat messages, or public repositories.** Do not use demo credentials in a production environment.

---

## 7. Database and Demo Data

BankMind AI uses MySQL for structured banking data. The development dataset was populated with synthetic records.

A database check during development reported these counts for selected tables:

| Table | Records reported |
|---|---:|
| Customers | 100 |
| Accounts | 150 |
| Transactions | 500 |
| Loans | 100 |
| Loan repayments | 1,245 |

These are development snapshot counts, not guaranteed counts for every installation.

- The database name is `bankmind_ai`.
- Database initialization is handled by the backend database initialization code.
- Synthetic seed scripts are stored under `database/seed/`.
- Load seed data in the order required by foreign-key dependencies.
- Use only synthetic/demo records in this project.

Do not load this dataset into a real banking database.

---

## 8. Local Python Environment Setup

Open PowerShell or the PyCharm terminal at the project root:

```powershell
cd "D:\Python\Project 1\BankMind-AI"
```

Create a virtual environment if one does not already exist:

```powershell
python -m venv .venv
```

Activate it:

```powershell
.\.venv\Scripts\Activate.ps1
```

Install project dependencies:

```powershell
python -m pip install -r requirements.txt
```

If setting up the backend separately and its own requirements file is present, install it as well:

```powershell
python -m pip install -r backend/requirements.txt
```

---

## 9. Run the Application Locally

Run the backend and frontend in separate terminals. Start MySQL first, either through Docker or a local MySQL service.

### Terminal 1 — FastAPI backend

From the project root, activate the virtual environment and run:

```powershell
python -m uvicorn app.main:app --reload --app-dir backend
```

Backend URL: `http://127.0.0.1:8000`

Swagger API documentation: `http://127.0.0.1:8000/docs`

### Terminal 2 — Streamlit frontend

From the project root, activate the virtual environment and run:

```powershell
python -m streamlit run frontend/streamlit_app.py
```

Default local Streamlit URL: `http://localhost:8501`

### Startup order

1. Start MySQL.
2. Start FastAPI.
3. Confirm the backend has completed startup.
4. Start Streamlit.
5. Open the Streamlit URL and sign in with an active demo account.

---

## 10. Run with Docker Compose

The project includes Dockerfiles for the backend and frontend and a `docker-compose.yml` file.

The current development setup uses `backend/.env` for container configuration. Run Compose commands from the project root and include the environment file.

Build and start:

```powershell
docker compose --env-file backend/.env up -d --build
```

Check container status:

```powershell
docker ps
```

View service logs:

```powershell
docker compose --env-file backend/.env logs --tail=100
```

Restart services:

```powershell
docker compose --env-file backend/.env restart
```

Stop services:

```powershell
docker compose --env-file backend/.env down
```

### Development service URLs

| Service | URL / Port |
|---|---|
| Streamlit frontend | http://localhost:8502 |
| FastAPI backend | http://localhost:8000 |
| FastAPI Swagger docs | http://localhost:8000/docs |
| MySQL host port | `3307` |

These host ports reflect the current development configuration, where the default Streamlit and MySQL host ports were already in use. If Compose port mappings change, use the updated host ports.

### Persistent data warning

The Compose setup uses persistent Docker volumes for database and vector-store data. To preserve development data, do not run:

```powershell
docker compose down -v
```

The `-v` option removes named volumes and can delete persisted MySQL and ChromaDB data. Use it only when you intentionally want to remove that data and have a verified backup.

---

## 11. Authentication and Authorization

The application uses JWT-based authentication.

- The login endpoint accepts the user's email in the OAuth2 `username` field and the password in the `password` field.
- On successful authentication, the API returns an `access_token` and `token_type`.
- Streamlit stores the access token in session state.
- Protected requests send the token as a Bearer token.
- FastAPI validates the token and applies role and branch authorization to protected banking operations.

### Roles

| Role | Intended access |
|---|---|
| `BANK_EMPLOYEE` | Banking reports for the employee's assigned branch |
| `BANK_MANAGER` | Banking reports for the manager's assigned branch |
| `SYSTEM_ADMIN` | System-wide report access across branches |

An employee or manager without a branch assignment is denied branch-scoped report access. A system administrator is not restricted to a single branch.

### HTTP status meanings

| Status | Meaning |
|---|---|
| `200` | Request succeeded |
| `401` | Missing, invalid, or expired authentication |
| `403` | User is authenticated but not authorized for the requested operation |

A valid JWT does not automatically grant access to every branch or endpoint. Authorization must be enforced by the backend, including when banking tools are called by the AI agent.

---

## 12. Banking Reports

The implemented reporting areas include:

- Dashboard summary
- Cash flow report
- Debit and credit report
- Loan portfolio summary
- Loans by type
- Loan repayment summary
- Overdue repayment details

Date-based reports accept date filters through their API query parameters. Refer to the live Swagger documentation at `/docs` for current request schemas and response fields.

Branch-scoped reports use the authenticated user's access context. The system administrator role can access reports across branches.

---

## 13. AI Assistant, RAG, LangGraph and MCP

The AI assistant is designed to answer banking questions using the configured agent workflow and available banking tools.

### RAG workflow

1. Sample policy PDFs are loaded from `backend/documents/`.
2. Documents are split into smaller text chunks.
3. Embeddings are generated using the configured embedding model.
4. Chunks and embeddings are stored in ChromaDB.
5. A user question is used to retrieve relevant document chunks.
6. Retrieved context is made available to the AI workflow to help formulate a response.

### Agent and MCP workflow

- LangChain provides LLM and tool integration.
- LangGraph orchestrates the agent workflow and state.
- The MCP client connects to the configured MCP server.
- MCP tools expose selected banking operations to the agent.
- Banking tools validate the authenticated user's access before returning branch-scoped report data.
- The agent can use banking tool results and retrieved policy context when responding.

### MCP banking tools

The MCP integration exposes selected operations such as:

- Loan portfolio summary
- Loans by type
- Repayment summary
- Overdue repayment details
- Banking policy search

### Important policy-data limitation

The policy PDFs included with this educational project are synthetic examples. Their contents are not official bank policies, legal advice, or regulatory guidance. Any policy response should be checked against authoritative documents before real-world use.

---

## 14. Testing

The backend contains tests covering areas such as:

- SQLAlchemy models and relationships
- Agent memory and state
- Banking agent behavior
- Embeddings and PDF loading
- RAG-related functionality
- MCP agent integration

### Run the test suite in Docker

With the backend container running:

```powershell
docker exec bankmind-backend python -m pytest -v
```

### Verified test result

On November 29, 2026, the test suite was run inside the `bankmind-backend` container and reported:

```text
18 passed, 1 warning in 15.46s
```

The warning was a deprecation warning related to `langchain-community`. Re-run the test suite after code changes and before presenting a new release.

### Manual integration checklist

- [ ] MySQL is reachable.
- [ ] FastAPI starts successfully.
- [ ] Swagger `/docs` opens.
- [ ] Streamlit starts successfully.
- [ ] An active employee can log in and log out.
- [ ] Dashboard loads for authorized users.
- [ ] Cash flow report loads.
- [ ] Debit and credit report loads.
- [ ] Loan summary loads.
- [ ] Repayment summary loads.
- [ ] AI assistant responds to a banking question.
- [ ] RAG can retrieve relevant sample policy content.
- [ ] MCP banking tools can be discovered and invoked.
- [ ] Unauthenticated protected requests return `401`.
- [ ] Authenticated users without required access receive `403`.
- [ ] Authorized users receive the expected report response.
- [ ] A successful employee login creates a `USER_LOGIN` audit record.

---

## 15. Security Notes

This project is a local educational demonstration, not a production banking platform.

Before any production use, a qualified team would need to implement and independently review, at minimum:

- Secret management and key rotation
- HTTPS and secure deployment configuration
- Strong password and account lifecycle policies
- Token expiration, revocation, and refresh strategy
- Fine-grained authorization for every endpoint and tool
- Comprehensive audit coverage, retention, and tamper protection
- Input validation, rate limiting, and abuse protection
- Database backups, recovery, and operational monitoring
- Privacy, compliance, and security assessments
- Human review and governance for AI-generated outputs
- Controls preventing the AI agent from performing unauthorized financial actions

Never use real customer or account data in this demo environment.

---

## 16. Suggested Demo Flow

For a short project demonstration:

1. Explain the problem: banking employees need a unified way to inspect reports and ask questions about banking information.
2. Sign in as an authorized demo employee.
3. Show the banking overview dashboard.
4. Generate a cash flow report for a date range.
5. Show debit/credit and loan reports.
6. Open the AI Assistant and ask a question about the loan portfolio.
7. Ask a policy question that can be answered using the sample policy documents.
8. Explain how the agent uses LangGraph, MCP tools, and RAG.
9. Demonstrate branch-level role-based access control and the `401` / `403` distinction.
10. Show a login audit record in MySQL.
11. Briefly explain the Docker Compose deployment and persistent data volumes.

Use only synthetic project data during the demonstration.

---

## 17. Troubleshooting

### `401 Unauthorized`

- Sign in again through the Streamlit login page.
- Confirm the frontend includes `Authorization: Bearer <token>` on protected requests.
- Check that the token has not expired.
- Check the backend logs for the underlying authentication error.

### `403 Forbidden`

- Confirm the user account is active.
- Confirm the user's role is permitted for the requested endpoint.
- Confirm an employee or manager has a branch assignment.
- Remember that a valid token does not automatically grant access to every branch.

### MySQL connection error

- Confirm the MySQL container or local MySQL service is running.
- Verify the database name and connection values in `backend/.env`.
- Check that the configured MySQL user has access to `bankmind_ai`.
- When using Docker Compose, use the database service name and container port for container-to-container communication; the host port is for connections from the host machine.

### Docker container is not healthy

Check containers:

```powershell
docker ps
```

Inspect backend logs:

```powershell
docker logs --tail=100 bankmind-backend
```

Inspect MySQL logs:

```powershell
docker logs --tail=100 bankmind-mysql
```

### OpenAI or AI assistant error

- Confirm the API key is configured in the backend environment.
- Check backend logs for provider, quota, network, or model errors.
- Confirm the agent and MCP server initialize successfully.
- Remember that an AI response can be incomplete or incorrect; verify important information.

### ChromaDB or retrieval error

- Confirm the sample documents exist in `backend/documents/`.
- Check that the configured ChromaDB persistence directory is writable.
- Confirm the embedding configuration is available.
- Review backend logs for document loading or retrieval errors.
- Avoid deleting Docker volumes unless you intend to remove the stored vector data.

---

## 18. Project Status

The development work has included:

- MySQL database and SQLAlchemy model layer
- Synthetic banking data generation and loading
- FastAPI banking report APIs
- Streamlit dashboard and report interface
- JWT authentication
- Role-based and branch-level report authorization
- AI banking assistant workflow
- RAG with ChromaDB
- LangChain and LangGraph integration
- MCP server, client, and banking tools
- Employee login audit logging
- Dockerfiles and Docker Compose deployment
- Backend automated tests

The Dockerized application was restarted and the backend health check was reported healthy during development. The backend test run on November 29, 2026, reported 18 passing tests. Repeat manual integration checks after significant code or configuration changes.

---

## 19. License and Use

Add a license file before publishing this repository. Until a license is selected, all rights remain with the project author.

This educational demonstration should not be represented as an officially certified banking, financial, compliance, or security product.
