#!/bin/bash
echo "🚀 Деплой Django приложения на beauty-print.ru"

cd public_html/app

# Создаем виртуальное окружение
python3 -m venv venv
source venv/bin/activate

# Устанавливаем зависимости
pip install -r requirements.txt

# Настраиваем Django
python manage.py migrate
python manage.py collectstatic --noinput

# Создаем суперпользователя
echo "from django.contrib.auth import get_user_model; User = get_user_model(); User.objects.create_superuser('admin', 'admin@beauty-print.ru', 'admin123')" | python manage.py shell

echo "✅ Деплой завершен!"
echo "🌐 Приложение доступно по адресу: https://beauty-print.ru/"