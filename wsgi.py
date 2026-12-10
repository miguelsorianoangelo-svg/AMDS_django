"""Root WSGI entrypoint for Vercel and WSGI servers."""
import os
import sys
from pathlib import Path

ROOT_DIR = Path(__file__).resolve().parent
STUDENT_DIR = ROOT_DIR / 'student_information_system'
TEACHER_DIR = ROOT_DIR / 'teacher_information_system'

for path in (str(STUDENT_DIR), str(TEACHER_DIR)):
    if path not in sys.path:
        sys.path.insert(0, path)

os.environ.setdefault('DJANGO_SETTINGS_MODULE', 'student_information_system.settings')

from django.core.wsgi import get_wsgi_application

application = get_wsgi_application()
