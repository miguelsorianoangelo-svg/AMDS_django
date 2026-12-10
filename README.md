# AMDS — Student and Teacher Management System

Django application with student and teacher record management and a refreshed dark-purple interface. This version is configured for the two PostgreSQL databases you have already created in pgAdmin 4.

## Existing PostgreSQL databases

- `amds_students` — student records and Django authentication/admin tables
- `amds_teachers` — teacher records

Both databases are expected on PostgreSQL 19 at `127.0.0.1:5432`, owned/accessed using your existing `postgres` login. No extra PostgreSQL role is required.

## Connect your local password

1. Extract this ZIP.
2. In the `AMDS` folder, copy `.env.example` and name the copy `.env`.
3. Open `.env` and replace `PUT_YOUR_POSTGRES_PASSWORD_HERE` with the PostgreSQL password you use in pgAdmin. Keep it private; do not paste it into ChatGPT or commit `.env` to GitHub.
4. Double-click `setup_windows.bat`. It creates a Python virtual environment, installs dependencies, checks the database connection, and runs migrations for both databases.
5. Double-click `run_windows.bat` and open `http://127.0.0.1:8000/`.

## Important database design

The main entry point is `student_information_system/manage.py`. It loads both the `students` and `teachers` apps. The database router sends student records and Django authentication tables to `amds_students`, and teacher records to `amds_teachers`. Run migrations for both database aliases whenever the models change.

## Deploy on Vercel

Vercel cannot connect to a PostgreSQL server running on your own computer. Create or use a hosted PostgreSQL database, then add these environment variables in **Vercel → Project → Settings → Environment Variables**:

- `DATABASE_URL` — connection URL for the student database, for example `postgresql://USER:PASSWORD@HOST:5432/amds_students?sslmode=require`.
- `TEACHER_DATABASE_URL` — connection URL for the teacher database. It can be the same hosted database if you want both sets of tables together.
- `MIGRATION_DATABASE_URL` and `TEACHER_MIGRATION_DATABASE_URL` — direct PostgreSQL URLs used by the Vercel build to apply migrations. Keep them secret.
- `DJANGO_SECRET_KEY` — a long, random secret value.

Add them to the **Production** environment and redeploy. The Vercel build runs migrations for both database aliases when the migration URLs are set. Keep all database URLs private; do not put them in GitHub. If you use separate databases, both need to be reachable from Vercel.

## GitHub

Create an empty GitHub repository named `AMDS_Django`, then double-click `github_setup_windows.bat` and paste your repository URL. The `.env`, local databases, and virtual environment are excluded from Git.

## Notes

- The PostgreSQL password is intentionally not included in this archive. You enter it locally in `.env`.
- Existing SQLite files are not bundled or migrated. Database tables are created by the included Django migrations. If you had real records in SQLite that you need to keep, tell me before adding data; they require a separate data migration.
- The original Django model field names and framework-required attributes are preserved to keep migrations and forms working. Custom variable names can use the AMDS suffix, but Django model fields and internal API names must not be renamed casually.
