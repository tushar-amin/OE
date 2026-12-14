# Hemora — Blood Bank Management System



run this in ps 

npx -y concurrently -k "npm run dev --prefix backend" "npm run dev --prefix frontend"

A full-stack MySQL-backed project based on the supplied `Blood_Bank_Management_System.sql` design. It retains the 12 source tables, names, key constraints, ENUMs and sample rows. The initializer intentionally excludes the source script's `DROP DATABASE`, query demonstrations, data-changing demonstrations, and test allocation. It creates `BloodBankDB` only if missing, creates missing tables, inserts the source sample rows with duplicate-safe inserts, installs the four source indexes, the allocation trigger, and `sp_bank_stock_report`.

## Requirements

- Node.js 20 or later and npm
- MySQL 8.0 (with privileges to create the database, tables, indexes, trigger and procedure)

## Run locally

1. Copy `.env.example` to `backend/.env` and set your local MySQL credentials. In PowerShell: `Copy-Item .env.example backend/.env`. The frontend never receives those credentials.
2. In a terminal, initialize the schema and seed data:

   ```powershell
   cd backend
   npm install
   npm run db:init
   ```

3. Start the API in that terminal:

   ```powershell
   npm run dev
   ```

4. In a second terminal:

   ```powershell
   cd frontend
   npm install
   npm run dev
   ```

5. Open <http://localhost:5173>. Admin demo sign-in uses `bbms.admin` / `9638520741` (configurable with `BBMS_ADMIN_USERNAME` and `BBMS_ADMIN_PASSWORD` in `backend/.env`). Select Hospital for the demo hospital sign-in: `hospital.demo` / `123456` (configurable with `BBMS_HOSPITAL_USERNAME` and `BBMS_HOSPITAL_PASSWORD`). The profile button opens the account menu and Log out. The REST API is at <http://localhost:4000/api>; `/api/health` checks the database connection.

The initializer is repeatable and non-destructive to existing rows. It does not reset the database or overwrite existing sample rows. To start over for a class demonstration, take a MySQL backup first and reset the database manually only when you deliberately want a clean seed.

## Implemented areas

- Separate routed views for dashboard, donors, five contact tables, blood banks, hospitals, donations, blood units, hospital requests, allocations, and reports.
- Paginated, server-side list/search endpoints and database-backed CRUD for the core entity tables.
- Transactional allocation validation, trigger-backed reservation, restricted allocation removal, and issuing reserved units.
- Dashboard aggregates, donation trend and blood-group availability, SQL reports, CSV export, and print action.
- Foreign-key/duplicate error responses and database validation errors surfaced in the interface.

## Notes

- Primary keys in the supplied schema are explicit integers rather than `AUTO_INCREMENT`. Forms ask for those IDs to preserve the source design.
- The source SQL remains the authority for screening ENUM values (`Pending`, `Approved`, `Rejected`).
- `REQUEST_DETAILS` uses `(Request_ID, Unit_ID)` as its primary key and a unique `Unit_ID`, matching the source weak-entity/allocation relationship.
- This project does not include authentication; the admin menu is a local dashboard identity, not an access-control boundary.
