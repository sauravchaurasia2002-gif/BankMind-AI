import streamlit as st
import requests
import pandas as pd
import uuid
import os

# -------------------------------------------------
# PAGE CONFIGURATION
# -------------------------------------------------

st.set_page_config(
    page_title="BankMind AI",
    page_icon="🏦",
    layout="wide"
)

API_BASE_URL = os.getenv(
    "API_BASE_URL",
    "http://127.0.0.1:8000"
)

# -------------------------------------------------
# AUTHENTICATION
# -------------------------------------------------

if "access_token" not in st.session_state:
    st.session_state.access_token = None

if not st.session_state.access_token:

    st.title("🏦 BankMind AI")
    st.subheader("Employee Login")

    with st.form("login_form"):

        email = st.text_input("Employee Email")

        password = st.text_input(
            "Password",
            type="password"
        )

        login_button = st.form_submit_button(
            "Login",
            use_container_width=True
        )

    if login_button:

        try:
            response = requests.post(
                f"{API_BASE_URL}/auth/login",
                data={
                    "username": email,
                    "password": password
                },
                timeout=15
            )

            if response.status_code == 200:

                token_data = response.json()

                st.session_state.access_token = (
                    token_data["access_token"]
                )

                st.success("Login successful!")
                st.rerun()

            elif response.status_code == 401:
                st.error("Invalid email or password.")

            elif response.status_code == 403:
                st.error("Your employee account is inactive.")

            else:
                st.error(
                    f"Login failed: {response.text}"
                )

        except requests.exceptions.RequestException as error:
            st.error(f"Backend connection error: {error}")

    st.stop()


# -------------------------------------------------
# API HELPER
# -------------------------------------------------

def get_auth_headers():
    return {
        "Authorization": (
            f"Bearer {st.session_state.access_token}"
        )
    }

def get_auth_headers():
    """Return the Bearer token for the currently logged-in employee."""
    token = st.session_state.get("access_token")
    if not token:
        return {}
    return {"Authorization": f"Bearer {token}"}


def get_api_data(endpoint):
    try:
        response = requests.get(
            f"{API_BASE_URL}{endpoint}",
            headers=get_auth_headers(),
            timeout=20
        )
        response.raise_for_status()
        return response.json()
    except requests.exceptions.RequestException as error:
        st.error(f"Backend connection error: {error}")
        return None


# -------------------------------------------------
# AI ASSISTANT API HELPER
# -------------------------------------------------


def ask_banking_agent(question, conversation_id):

    try:
        response = requests.post(
            f"{API_BASE_URL}/ai/chat",
            json={
                "question": question,
                "conversation_id": conversation_id
            },
            headers=get_auth_headers(),
            timeout=120
        )

        response.raise_for_status()
        return response.json()

    except requests.exceptions.Timeout:
        st.error("The AI Assistant took too long to respond.")
        return None

    except requests.exceptions.RequestException as error:
        st.error(f"AI Assistant connection error: {error}")
        return None



# -------------------------------------------------
# DATAFRAME HELPER
# -------------------------------------------------

def prepare_amount_data(records):
    if not records:
        return pd.DataFrame(columns=["Currency", "Amount"])

    return pd.DataFrame([
        {
            "Currency": item["currency"],
            "Amount": float(item["amount"])
        }
        for item in records
    ])


# -------------------------------------------------
# SIDEBAR
# -------------------------------------------------

st.sidebar.title("🏦 BankMind AI")

if st.sidebar.button("Logout"):

    st.session_state.access_token = None

    st.rerun()

st.sidebar.caption("Banking Intelligence Platform")

page = st.sidebar.radio(
    "Navigation",
    [
        "Dashboard",
        "Cash Flow Report",
        "Debit & Credit Report",
        "Loan Summary",
        "Repayment Summary",
        "AI Assistant"
    ]
)


# -------------------------------------------------
# DASHBOARD
# -------------------------------------------------

if page == "Dashboard":

    st.title("🏦 BankMind AI")
    st.subheader("Agentic Banking Intelligence & Decision Support Platform")

    st.divider()

    st.header("Banking Overview")

    if st.button("🔄 Refresh Dashboard"):
        st.rerun()

    data = get_api_data("/dashboard/summary")

    if data:

        # KPI CARDS

        col1, col2, col3, col4 = st.columns(4)

        col1.metric(
            "Total Customers",
            data.get("total_customers", 0)
        )

        col2.metric(
            "Total Accounts",
            data.get("total_accounts", 0)
        )

        col3.metric(
            "Total Transactions",
            data.get("total_transactions", 0)
        )

        col4.metric(
            "Total Loans",
            data.get("total_loans", 0)
        )

        st.divider()

        # ACCOUNT BALANCES

        st.subheader("💰 Account Balances")

        account_df = prepare_amount_data(
            data.get("account_balances", [])
        )

        if not account_df.empty:
            st.bar_chart(
                account_df,
                x="Currency",
                y="Amount"
            )
            st.dataframe(
                account_df,
                width="stretch",
                hide_index=True
            )
        else:
            st.info("No account balance data available.")

        st.divider()

        # TRANSACTION AMOUNTS

        st.subheader("💳 Transaction Amounts")

        transaction_df = prepare_amount_data(
            data.get("transaction_amounts", [])
        )

        if not transaction_df.empty:
            st.bar_chart(
                transaction_df,
                x="Currency",
                y="Amount"
            )
            st.dataframe(
                transaction_df,
                width="stretch",
                hide_index=True
            )
        else:
            st.info("No transaction data available.")

        st.divider()

        # OUTSTANDING LOANS

        st.subheader("🏦 Outstanding Loan Amounts")

        loan_df = prepare_amount_data(
            data.get("outstanding_loan_amounts", [])
        )

        if not loan_df.empty:
            st.bar_chart(
                loan_df,
                x="Currency",
                y="Amount"
            )
            st.dataframe(
                loan_df,
                width="stretch",
                hide_index=True
            )
        else:
            st.info("No outstanding loan data available.")


# -------------------------------------------------
# OTHER MODULES
# -------------------------------------------------


elif page == "Cash Flow Report":

    st.title("💰 Cash Flow Report")
    st.write("Analyze daily cash inflow and outflow.")

    st.divider()

    # Date selection
    col1, col2 = st.columns(2)

    with col1:
        start_date = st.date_input(
            "Start Date",
            value=pd.to_datetime("2024-11-22").date()
        )

    with col2:
        end_date = st.date_input(
            "End Date",
            value=pd.to_datetime("2024-12-31").date()
        )

    if st.button("Generate Cash Flow Report"):

        if start_date > end_date:
            st.error("End date cannot be earlier than start date.")

        else:
            params = {
                "start_date": start_date.isoformat(),
                "end_date": end_date.isoformat()
            }

            try:
                response = requests.get(
                    f"{API_BASE_URL}/reports/cash-flow",
                    params=params,
                    headers=get_auth_headers(),
                    timeout=20
                )

                response.raise_for_status()
                report = response.json()

                daily_reports = report.get(
                    "daily_reports", []
                )

                if not daily_reports:
                    st.warning(
                        "No cash flow data available for this date range."
                    )

                else:
                    df = pd.DataFrame(daily_reports)

                    # Convert amount columns to numeric
                    for column in [
                        "total_inflow",
                        "total_outflow",
                        "net_cash_flow"
                    ]:
                        df[column] = pd.to_numeric(
                            df[column],
                            errors="coerce"
                        ).fillna(0)

                    # Summary calculations
                    total_inflow = df["total_inflow"].sum()
                    total_outflow = df["total_outflow"].sum()
                    net_cash_flow = total_inflow - total_outflow

                    st.divider()
                    st.subheader("Cash Flow Summary")

                    c1, c2, c3 = st.columns(3)

                    c1.metric(
                        "Total Inflow",
                        f"₹{total_inflow:,.2f}"
                    )

                    c2.metric(
                        "Total Outflow",
                        f"₹{total_outflow:,.2f}"
                    )

                    c3.metric(
                        "Net Cash Flow",
                        f"₹{net_cash_flow:,.2f}"
                    )

                    st.divider()

                    # Daily cash flow chart
                    st.subheader("Daily Cash Flow Analysis")

                    chart_df = df.set_index("report_date")[
                        [
                            "total_inflow",
                            "total_outflow"
                        ]
                    ]

                    st.line_chart(chart_df)

                    st.subheader("Daily Net Cash Flow")

                    net_df = df.set_index("report_date")[
                        ["net_cash_flow"]
                    ]

                    st.bar_chart(net_df)

                    st.divider()

                    # Detailed report
                    st.subheader("Daily Transaction Details")

                    st.dataframe(
                        df,
                        width="stretch",
                        hide_index=True
                    )

                    # Download report
                    csv_data = df.to_csv(index=False)

                    st.download_button(
                        label="Download Cash Flow Report",
                        data=csv_data,
                        file_name="cash_flow_report.csv",
                        mime="text/csv"
                    )

            except requests.exceptions.RequestException as error:
                st.error(f"Unable to generate report: {error}")



elif page == "Debit & Credit Report":

    st.title("💳 Debit & Credit Report")
    st.write("Analyze daily debit and credit transactions.")

    st.divider()

    # Date and status filters
    col1, col2, col3 = st.columns(3)

    with col1:
        start_date = st.date_input(
            "Start Date",
            value=pd.to_datetime("2024-11-22").date(),
            key="debit_credit_start"
        )

    with col2:
        end_date = st.date_input(
            "End Date",
            value=pd.to_datetime("2024-12-31").date(),
            key="debit_credit_end"
        )

    with col3:
        status_filter = st.selectbox(
            "Transaction Status",
            [
                "ALL",
                "COMPLETED",
                "PENDING",
                "FAILED",
                "REVERSED"
            ]
        )

    if st.button("Generate Debit & Credit Report"):

        if start_date > end_date:
            st.error("End date cannot be earlier than start date.")

        else:
            params = {
                "start_date": start_date.isoformat(),
                "end_date": end_date.isoformat()
            }

            if status_filter != "ALL":
                params["status"] = status_filter

            try:
                response = requests.get(
                    f"{API_BASE_URL}/reports/debit-credit",
                    params=params,
                    headers=get_auth_headers(),
                    timeout=20
                )

                response.raise_for_status()
                report = response.json()

                daily_reports = report.get("daily_reports", [])

                st.divider()
                st.subheader("Debit & Credit Summary")

                if not daily_reports:
                    st.warning(
                        "No transactions found for the selected filters."
                    )

                else:
                    df = pd.DataFrame(daily_reports)

                    # Convert amount and count columns
                    numeric_columns = [
                        "debit_total",
                        "credit_total",
                        "debit_count",
                        "credit_count",
                        "transaction_count"
                    ]

                    for column in numeric_columns:
                        df[column] = pd.to_numeric(
                            df[column],
                            errors="coerce"
                        ).fillna(0)

                    total_debit = df["debit_total"].sum()
                    total_credit = df["credit_total"].sum()

                    total_debit_count = int(
                        df["debit_count"].sum()
                    )

                    total_credit_count = int(
                        df["credit_count"].sum()
                    )

                    # Summary metrics
                    c1, c2 = st.columns(2)

                    c1.metric(
                        "Total Debit",
                        f"₹{total_debit:,.2f}"
                    )

                    c2.metric(
                        "Total Credit",
                        f"₹{total_credit:,.2f}"
                    )

                    c3, c4 = st.columns(2)

                    c3.metric(
                        "Debit Transactions",
                        f"{total_debit_count:,}"
                    )

                    c4.metric(
                        "Credit Transactions",
                        f"{total_credit_count:,}"
                    )

                    st.divider()

                    # Daily aggregation
                    st.subheader("Daily Debit vs Credit")

                    daily_df = (
                        df.groupby("report_date")[
                            ["debit_total", "credit_total"]
                        ]
                        .sum()
                        .sort_index()
                    )

                    st.bar_chart(daily_df)

                    st.divider()

                    # Detailed transaction report
                    st.subheader("Daily Transaction Details")

                    st.dataframe(
                        df,
                        width="stretch",
                        hide_index=True
                    )

                    # Download report
                    csv_data = df.to_csv(index=False)

                    st.download_button(
                        "Download Debit & Credit Report",
                        data=csv_data,
                        file_name="debit_credit_report.csv",
                        mime="text/csv"
                    )

            except requests.exceptions.RequestException as error:
                st.error(
                    f"Unable to generate Debit & Credit Report: {error}"
                )



elif page == "Loan Summary":

    st.title("🏦 Loan Summary")
    st.write("Analyze the bank's loan portfolio.")

    st.divider()

    if st.button("Refresh Loan Summary"):

        try:
            response = requests.get(
                f"{API_BASE_URL}/reports/loans/summary",
                headers=get_auth_headers(),
                timeout=20
            )

            response.raise_for_status()
            report = response.json()

            # Total loan count
            total_loans = report.get("total_loans", 0)

            st.subheader("Loan Portfolio Overview")

            st.metric(
                "Total Loans",
                f"{total_loans:,}"
            )

            st.divider()

            # Principal amounts by currency
            st.subheader("Principal & Outstanding Amount")

            principal_data = report.get(
                "total_principal_by_currency", []
            )

            if principal_data:
                principal_df = pd.DataFrame(principal_data)

                for column in [
                    "total_principal",
                    "outstanding_principal"
                ]:
                    principal_df[column] = pd.to_numeric(
                        principal_df[column],
                        errors="coerce"
                    ).fillna(0)

                st.dataframe(
                    principal_df,
                    width="stretch",
                    hide_index=True
                )

                st.bar_chart(
                    principal_df.set_index("currency")[
                        ["total_principal", "outstanding_principal"]
                    ]
                )

            st.divider()

            # Loans by status
            st.subheader("Loans by Status")

            status_data = report.get("loans_by_status", [])

            if status_data:
                status_df = pd.DataFrame(status_data)

                st.dataframe(
                    status_df,
                    width="stretch",
                    hide_index=True
                )

                st.bar_chart(
                    status_df.set_index("loan_status")["total_loans"]
                )

            st.divider()


            # -------------------------------------------------
            # LOANS BY TYPE
            # -------------------------------------------------

            st.divider()
            st.subheader("Loans by Type")

            # Call the separate Loan Type API
            type_report = get_api_data("/reports/loans/by-type")

            if type_report:

                total_loan_types = type_report.get(
                    "total_loan_types", 0
                )

                type_data = type_report.get(
                    "loans_by_type", []
                )

                st.metric(
                    "Total Loan Types",
                    total_loan_types
                )

                if type_data:

                    type_df = pd.DataFrame(type_data)

                    # Convert financial columns to numeric
                    for column in [
                        "total_principal",
                        "outstanding_principal",
                        "total_loans"
                    ]:
                        type_df[column] = pd.to_numeric(
                            type_df[column],
                            errors="coerce"
                        ).fillna(0)

                    # Loan type details
                    st.subheader("Loan Type Details")

                    st.dataframe(
                        type_df,
                        width="stretch",
                        hide_index=True
                    )

                    # Loan count chart
                    st.subheader("Loan Distribution by Type")

                    loan_count_df = (
                        type_df.groupby("loan_type")["total_loans"]
                        .sum()
                        .sort_values(ascending=False)
                    )

                    st.bar_chart(loan_count_df)

                    # Principal amount chart
                    st.subheader("Principal Amount by Loan Type")

                    principal_chart_df = (
                        type_df.groupby("loan_type")[
                            [
                                "total_principal",
                                "outstanding_principal"
                            ]
                        ]
                        .sum()
                    )

                    st.bar_chart(principal_chart_df)

                else:
                    st.warning("No loan type records found.")

            else:
                st.error("Unable to fetch loan type information.")
        except requests.exceptions.RequestException as error:
            st.error(f"Unable to fetch loan summary: {error}")




elif page == "Repayment Summary":

    st.title("💳 Repayment Summary")
    st.write("Monitor loan repayments, collections, and overdue installments.")

    st.divider()

    if st.button("Refresh Repayment Summary"):

        # Fetch repayment summary
        repayment_report = get_api_data(
            "/reports/loans/repayments"
        )

        # Fetch overdue repayment report
        overdue_report = get_api_data(
            "/reports/loans/overdue"
        )

        if repayment_report and overdue_report:

            # -------------------------------------------------
            # PREPARE REPAYMENT DATA
            # -------------------------------------------------

            total_repayments = repayment_report.get(
                "total_repayments", 0
            )

            repayment_data = repayment_report.get(
                "repayments_by_status", []
            )

            repayment_df = pd.DataFrame(repayment_data)

            if not repayment_df.empty:

                numeric_columns = [
                    "total_repayments",
                    "principal_amount",
                    "interest_amount",
                    "total_amount",
                    "paid_amount"
                ]

                for column in numeric_columns:
                    if column in repayment_df.columns:
                        repayment_df[column] = pd.to_numeric(
                            repayment_df[column],
                            errors="coerce"
                        ).fillna(0)

            # -------------------------------------------------
            # PREPARE OVERDUE DATA
            # -------------------------------------------------

            overdue_count = overdue_report.get(
                "total_overdue_installments", 0
            )

            overdue_amount_data = overdue_report.get(
                "total_overdue_amount_by_currency", []
            )

            overdue_installment_data = overdue_report.get(
                "overdue_installments", []
            )

            overdue_amount_df = pd.DataFrame(
                overdue_amount_data
            )

            overdue_df = pd.DataFrame(
                overdue_installment_data
            )

            # -------------------------------------------------
            # KPI OVERVIEW
            # -------------------------------------------------

            st.subheader("Repayment Overview")

            total_collected = 0

            if not repayment_df.empty and "paid_amount" in repayment_df.columns:
                total_collected = repayment_df["paid_amount"].sum()

            col1, col2 = st.columns(2)

            with col1:
                st.metric(
                    "Total Repayments",
                    f"{total_repayments:,}"
                )

            with col2:
                st.metric(
                    "Total Amount Collected",
                    f"₹{total_collected:,.2f}"
                )

            col3, col4 = st.columns(2)

            with col3:
                st.metric(
                    "Overdue Installments",
                    f"{overdue_count:,}"
                )

            with col4:
                if not overdue_amount_df.empty:

                    overdue_amount_df["amount"] = pd.to_numeric(
                        overdue_amount_df["amount"],
                        errors="coerce"
                    ).fillna(0)

                    overdue_amount_text = " | ".join(
                        f"{row['currency']} {float(row['amount']):,.2f}"
                        for _, row in overdue_amount_df.iterrows()
                    )
                else:
                    overdue_amount_text = "₹0.00"

                st.metric(
                    "Overdue Amount",
                    overdue_amount_text
                )

            st.divider()

            # -------------------------------------------------
            # REPAYMENTS BY STATUS
            # -------------------------------------------------

            st.subheader("Repayments by Status")

            if not repayment_df.empty:

                st.dataframe(
                    repayment_df,
                    width="stretch",
                    hide_index=True
                )

                st.subheader("Repayment Count by Status")

                status_count_df = (
                    repayment_df.groupby("payment_status")[
                        "total_repayments"
                    ]
                    .sum()
                    .sort_values(ascending=False)
                )

                st.bar_chart(status_count_df)

                st.subheader("Repayment Amount by Status")

                # Calculate the remaining unpaid amount
                repayment_df["remaining_amount"] = (
                        repayment_df["total_amount"] -
                        repayment_df["paid_amount"]
                )

                amount_columns = [
                    "paid_amount",
                    "remaining_amount"
                ]

                amount_chart_df = (
                    repayment_df.groupby("payment_status")[
                        amount_columns
                    ]
                    .sum()
                )

                st.bar_chart(amount_chart_df)

            else:
                st.info("No repayment records found.")

            st.divider()

            # -------------------------------------------------
            # OVERDUE AMOUNT BY CURRENCY
            # -------------------------------------------------

            st.subheader("Overdue Amount by Currency")

            if not overdue_amount_df.empty:

                st.dataframe(
                    overdue_amount_df,
                    width="stretch",
                    hide_index=True
                )

            else:
                st.success("No overdue amounts found.")

            st.divider()

            # -------------------------------------------------
            # OVERDUE INSTALLMENT DETAILS
            # -------------------------------------------------

            st.subheader("Overdue Installment Details")

            if not overdue_df.empty:

                for column in [
                    "total_amount",
                    "paid_amount",
                    "remaining_amount"
                ]:
                    if column in overdue_df.columns:
                        overdue_df[column] = pd.to_numeric(
                            overdue_df[column],
                            errors="coerce"
                        ).fillna(0)

                st.dataframe(
                    overdue_df,
                    width="stretch",
                    hide_index=True
                )

                st.subheader("Overdue Amount by Installment")

                st.bar_chart(
                    overdue_df.set_index("repayment_id")[
                        "remaining_amount"
                    ]
                )

            else:
                st.success("There are no overdue installments.")

        else:
            st.error(
                "Unable to fetch repayment information. "
                "Please check whether the FastAPI backend is running."
            )



elif page == "AI Assistant":

    st.title("🤖 BankMind AI Assistant")

    st.write(
        "Your intelligent banking assistant. "
        "Ask questions about loans, repayments, "
        "overdue installments, and banking reports."
    )

    st.divider()

    # -------------------------------------------------
    # INITIALIZE CHAT HISTORY
    # -------------------------------------------------

    if "banking_chat_history" not in st.session_state:
        st.session_state.banking_chat_history = []

    if "conversation_id" not in st.session_state:
        st.session_state.conversation_id = str(uuid.uuid4())

    # -------------------------------------------------
    # CLEAR CHAT BUTTON
    # -------------------------------------------------

    col1, col2 = st.columns([5, 1])

    with col2:
        if st.button("Clear Chat"):
            st.session_state.banking_chat_history = []

            # Start a completely new conversation
            st.session_state.conversation_id = str(uuid.uuid4())

            st.rerun()

    # -------------------------------------------------
    # DISPLAY CHAT HISTORY
    # -------------------------------------------------

    for message in st.session_state.banking_chat_history:

        with st.chat_message(message["role"]):

            st.markdown(message["content"])

    # -------------------------------------------------
    # CHAT INPUT
    # -------------------------------------------------

    question = st.chat_input(
        "Ask your banking question..."
    )

    if question:

        # Display employee question
        with st.chat_message("user"):
            st.markdown(question)

        # Save employee question
        st.session_state.banking_chat_history.append(
            {
                "role": "user",
                "content": question
            }
        )

        # Call AI Agent
        with st.chat_message("assistant"):

            with st.spinner(
                "BankMind AI is analyzing banking data..."
            ):

                result = ask_banking_agent(
                    question,
                    st.session_state.conversation_id
                )

                if result and result.get("status") == "success":

                    answer = result.get(
                        "answer",
                        "No response generated."
                    )

                    st.markdown(answer)

                    st.session_state.banking_chat_history.append(
                        {
                            "role": "assistant",
                            "content": answer
                        }
                    )

                else:

                    st.error(
                        "Unable to get a response from BankMind AI."
                    )
