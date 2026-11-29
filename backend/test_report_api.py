
import getpass
import requests

BASE_URL = "http://localhost:8000"

ACCOUNTS = [
    ("employee1@bankmind.ai", "Branch 1 Employee"),
    ("employee3@bankmind.ai", "Branch 2 Employee"),
    ("manager2@bankmind.ai", "Branch 2 Manager"),
    ("admin@bankmind.ai", "System Administrator"),
    ("test.employee@example.com", "Unassigned Employee"),
]

REPORTS = {
    "/reports/loans/summary": {},
    "/reports/loans/by-type": {},
    "/reports/loans/repayments": {},
    "/reports/loans/overdue": {},
    "/reports/cash-flow": {
        "start_date": "2026-01-01",
        "end_date": "2026-12-31",
    },
    "/reports/debit-credit": {
        "start_date": "2026-01-01",
        "end_date": "2026-12-31",
    },
}


def main():
    session = requests.Session()

    print("\nBANKMIND AI - API SECURITY TEST")
    print("=" * 45)

    for email, label in ACCOUNTS:
        print(f"\nTesting: {label}")
        print("-" * 40)

        password = getpass.getpass(f"Password for {email}: ")

        try:
            login = session.post(
                f"{BASE_URL}/auth/login",
                data={
                    "username": email,
                    "password": password,
                },
                timeout=20,
            )

            if login.status_code != 200:
                print(f"LOGIN FAILED: HTTP {login.status_code}")
                continue

            token = login.json().get("access_token")

            if not token:
                print("LOGIN FAILED: No access token returned.")
                continue

            headers = {"Authorization": f"Bearer {token}"}

            profile = session.get(
                f"{BASE_URL}/auth/me",
                headers=headers,
                timeout=20,
            )

            print(f"Profile status: HTTP {profile.status_code}")

            if profile.status_code == 200:
                user = profile.json()
                print(
                    "Authenticated profile:",
                    {
                        key: user.get(key)
                        for key in ("email", "role", "branch_id")
                        if key in user
                    },
                )

            for path, params in REPORTS.items():
                response = session.get(
                    f"{BASE_URL}{path}",
                    headers=headers,
                    params=params,
                    timeout=30,
                )

                print(f"{path}: HTTP {response.status_code}")

            print("Account test completed.")

        except requests.RequestException as error:
            print(f"Request failed: {type(error).__name__}")

        finally:
            password = None
            session.cookies.clear()

    print("\nAPI SECURITY TEST COMPLETED.")


if __name__ == "__main__":
    main()
