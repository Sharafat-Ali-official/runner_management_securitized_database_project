# Runner Management System - Database Security Implementation

**Author:** SHARAFAT_ALI_OFFICIAL

## Project Requirements

A secure PostgreSQL database for managing runner activities with four core entities:

- **Runners**: Store personal details (ID, Name, Email, Max Run, Created At).
- **Store Gear**: Track equipment purchases (Item Name, Size, Purchase Price, Date).
- **Daily Diet**: Monitor daily meals (Breakfast/Lunch/Dinner flags, Total Calories, Daily Billing).
- **Laundry**: Manage washing services (Piece Count, Cost Per Piece, Auto-calculated Total Billing).

## Security Architecture & Techniques

This database implements a **"Zero Trust"** security model using the following PostgreSQL features:

1. **Separation of Duties (3-Tier Role Model)**
   - `runner_app_role`: Limited CRUD operations for the application.
   - `runner_admin_role`: Full access for emergency maintenance (Break-Glass).
   - `runner_dev_role`: Strictly read-only access, restricted to non-sensitive data.

2. **Default Deny (Principle of Least Privilege)**
   - All public privileges are revoked immediately after table creation.
   - Permissions are granted explicitly and minimally based on role requirements.

3. **Column-Level Security (Dynamic Masking)**
   - Sensitive columns (e.g., `email`) are hidden from developers using secure `VIEW`s.

4. **Row-Level Security (RLS) - Multi-tenancy**
   - Enforced via session variables (`app.current_runner_id`).
   - Guarantees that Runner A can never access or modify Runner B's data.

5. **Stored Procedures (The "Vending Machine" Pattern)**
   - Direct `INSERT/UPDATE/DELETE` privileges are revoked on critical tables.
   - Application is forced to execute predefined functions (`add_laundry_entry`, etc.).
   - Functions run with `SECURITY DEFINER` to perform safe, validated operations.

6. **Audit Trail (Non-repudiation)**
   - Triggers automatically log every `INSERT`, `UPDATE`, and `DELETE` on sensitive tables.
   - Captures `old_data`, `new_data`, `changed_by`, and `changed_at` in JSONB format for immutable history.

## Crucial Deployment Privileges & Permissions Matrix

When deploying this database to a new environment, apply these exact privilege sets:

| Role | Schema (USAGE) | Tables (Base) | Views | Functions (EXECUTE) | RLS Bypass |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **runner_app_role** | ✅ Granted | `SELECT/INSERT/UPDATE/DELETE` (Filtered by RLS) | ❌ N/A | ✅ `add_laundry_entry`, `add_diet_record` | ❌ No (RLS Active) |
| **runner_admin_role** | ✅ Granted | `ALL PRIVILEGES` (Full DML/DDL) | ❌ N/A | ✅ All | ✅ Yes (Bypasses RLS) |
| **runner_dev_role** | ✅ Granted | ❌ None (Default Deny) | ✅ `SELECT` on `v_developer_runners` | ❌ N/A | ❌ No |

> **Important Note:** The `runner_admin_role` should only be used via a secure jump host or bastion server in production. All admin actions are automatically logged in the `audit_log` table.

## Tech Stack

- **Database Engine:** PostgreSQL 15+
- **Language:** PL/pgSQL
- **Extensions Used:** JSONB (for audit logging)

## Setup Instructions

1.  Execute files in numerical order:
    - `schema.sql`
    - `tables.sql`
    - `audit_log.sql`
    - `views.sql`
    - `row_level_security.sql`
    - `VM_security.sql`
    - `test_file.sql`
    - `final_test.sql`
2.  **Application Connection:** The app must set `app.current_runner_id` immediately after connecting to activate RLS.
3.  **Admin Access:** Admins must connect with `runner_admin_role` and ensure they are logged by the audit system.

## Testing the Security

Run the provided test scripts to verify:
- Direct table modifications are rejected.
- RLS prevents cross-tenant data access.
- Vending machines correctly validate input before insertion.