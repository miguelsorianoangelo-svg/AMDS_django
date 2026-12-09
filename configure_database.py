"""Create the local AMDS .env file without displaying the PostgreSQL password."""
from getpass import getpass
from pathlib import Path
import secrets

ROOT = Path(__file__).resolve().parent
ENV_FILE = ROOT / ".env"


def env_quote(value: str) -> str:
    return '"' + value.replace('\\', '\\\\').replace('"', '\\"').replace('\n', '') + '"'


def main() -> None:
    print("AMDS PostgreSQL configuration")
    print("Enter the same password you use to connect to PostgreSQL 19 in pgAdmin.")
    password = getpass("PostgreSQL password for user 'postgres': ")
    if not password:
        print("No password entered. Setup cancelled.")
        raise SystemExit(1)

    secret = secrets.token_urlsafe(48)
    content = "\n".join([
        "# Generated locally by configure_database.py. Keep this file private.",
        "DJANGO_DEBUG=True",
        "DJANGO_ALLOWED_HOSTS=127.0.0.1,localhost",
        f"DJANGO_SECRET_KEY={env_quote(secret)}",
        "DB_NAME=amds_students",
        "TEACHER_DB_NAME=amds_teachers",
        "DB_USER=postgres",
        f"DB_PASSWORD={env_quote(password)}",
        "DB_HOST=127.0.0.1",
        "DB_PORT=5432",
        "",
    ])
    ENV_FILE.write_text(content, encoding="utf-8")
    print("Local .env file created. Your password was not displayed.")
    print("The .env file is excluded from Git by .gitignore.")


if __name__ == "__main__":
    main()
