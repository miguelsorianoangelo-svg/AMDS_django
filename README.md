# AMDS — Student and Teacher Management System

This Django project uses two PostgreSQL databases managed with pgAdmin 4:

- `amds_students` — student records and Django authentication/admin tables
- `amds_teachers` — teacher records

## First-time setup on Windows

1. Extract the ZIP to a normal folder, for example `C:\AMDS`.
2. Confirm PostgreSQL 19 is running and that both databases exist in pgAdmin 4.
3. Double-click `setup_windows.bat`.
4. The setup creates a Python virtual environment and installs the required packages. It then asks for the PostgreSQL `postgres` password in a hidden prompt. Type the same password you use in pgAdmin and press Enter. The password is saved only in a local `.env` file, which is excluded from Git.
5. The script runs Django checks and migrations for both databases.
6. Double-click `run_windows.bat` and open `http://127.0.0.1:8000/`.

The main Django entry point is `student_information_system/manage.py`. It loads both the student and teacher apps. The database router sends the `teachers` app to the `teachers` database alias and keeps student/authentication tables in `default` (`amds_students`).

## GitHub

Create an empty GitHub repository, then run `github_setup_windows.bat` and paste the repository URL when prompted. Do not upload `.env`, local databases, or the virtual environment. `.gitignore` excludes them.

## Notes

- This package does not contain your PostgreSQL password. You enter it locally during setup; never send it in chat or commit it to GitHub.
- The original SQLite database files are not included in this PostgreSQL setup package. If you need existing SQLite records, export/migrate those records separately before deleting or replacing the original project.
- Django-required model fields, app labels, and internal names are kept intact to preserve compatibility with Django migrations and forms.
- This setup script can configure your local project, but it must be run on your Windows computer because it needs your locally installed PostgreSQL server and password.
