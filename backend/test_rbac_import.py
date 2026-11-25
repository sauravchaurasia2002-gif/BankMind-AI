
from app.core.security import (
    get_current_user,
    require_roles
)

print("\nBankMind AI - RBAC Configuration Test")
print("-----------------------------------")

print("PASS: Current user dependency imported")

employee_access = require_roles("BANK_EMPLOYEE")
manager_access = require_roles("BANK_MANAGER")
admin_access = require_roles("SYSTEM_ADMIN")

print("PASS: Employee role checker created")
print("PASS: Manager role checker created")
print("PASS: Admin role checker created")

print("\nRBAC CONFIGURATION TEST PASSED!")
