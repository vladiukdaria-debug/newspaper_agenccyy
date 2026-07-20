#!/usr/bin/env bash

set -o errexit

pip install -r requirements.txt

python manage.py collectstatic --no-input

python manage.py migrate

python manage.py shell <<'PY'
import os

from django.contrib.auth import get_user_model

User = get_user_model()

username = os.environ.get("TEST_USER_USERNAME")
password = os.environ.get("TEST_USER_PASSWORD")

if username and password:
    user, _ = User.objects.get_or_create(username=username)
    user.set_password(password)
    user.save()
PY
