#!/usr/bin/python3
import sys
import os

# Добавляем пути к проекту
project_dir = os.path.dirname(os.path.dirname(os.path.abspath(__file__))) + '/app'
if project_dir not in sys.path:
    sys.path.insert(0, project_dir)

os.environ.setdefault('DJANGO_SETTINGS_MODULE', 'helloproject.settings')

from django.core.servers.fastcgi import runfastcgi
runfastcgi(method="threaded", daemonize="false")