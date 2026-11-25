
from app.tools.banking_tools import BANKING_TOOLS


print("BankMind AI Banking Tools")
print("-------------------------")

for banking_tool in BANKING_TOOLS:
    print(
        f"Tool Name: {banking_tool.name}"
    )
    print(
        f"Description: {banking_tool.description}"
    )
    print()

print("Total Banking Tools:", len(BANKING_TOOLS))

print("\nBanking tools registration test successful!")
