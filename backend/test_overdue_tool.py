
from app.tools.banking_tools import get_overdue_repayments

print("Testing overdue repayment banking tool...")

try:
    result = get_overdue_repayments.invoke({})

    print("\nTool Response:")
    print(result)

except Exception as error:
    print("\nTool execution failed:")
    print(type(error).__name__, str(error))
