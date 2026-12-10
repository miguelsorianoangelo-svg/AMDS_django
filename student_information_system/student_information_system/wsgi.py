"""
WSGI config for student_information_system project.

It exposes the WSGI callable as a module-level variable named ``application``.

For more information on this file, see
https://docs.djangoproject.com/en/6.1/howto/deployment/wsgi/
"""

import os
import sys
from pathlib import Path

from django.core.wsgi import get_wsgi_application

BASE_DIR = Path(__file__).resolve().parent.parent
TEACHER_DIR = BASE_DIR.parent / 'teacher_information_system'
for path in (str(BASE_DIR), str(TEACHER_DIR)):
    if path not in sys.path:
        sys.path.insert(0, path)

os.environ.setdefault('DJANGO_SETTINGS_MODULE', 'student_information_system.settings')

application = get_wsgi_application()
