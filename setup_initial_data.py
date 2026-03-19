#!/usr/bin/env python
"""
Initial Data Setup Script for UPG MIS
Run this after migrations to create the default admin user.

Usage:
    python manage.py shell < setup_initial_data.py

Or run directly:
    python setup_initial_data.py
"""

import os
import sys
import django

# Setup Django environment
os.environ.setdefault('DJANGO_SETTINGS_MODULE', 'upg_system.settings')

# Add project to path
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))

django.setup()

from accounts.models import User

def create_admin_user():
    """Create the default admin user"""
    username = 'admin'
    password = 'Admin@2024'
    email = 'admin@example.com'

    if User.objects.filter(username=username).exists():
        print(f"Admin user '{username}' already exists.")
        return

    user = User.objects.create_superuser(
        username=username,
        email=email,
        password=password,
        first_name='System',
        last_name='Administrator',
        role='system_admin'
    )

    print(f"Created admin user:")
    print(f"  Username: {username}")
    print(f"  Password: {password}")
    print(f"  Email: {email}")
    print(f"\n*** IMPORTANT: Change this password after first login! ***")

if __name__ == '__main__':
    create_admin_user()
