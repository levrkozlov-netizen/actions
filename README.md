# GitHub Actions + Self-Hosted Runner

Учебный проект для практической работы: запуск веб-приложения и PostgreSQL через Docker Compose, проверка API и базы данных, использование GitHub Secrets и сохранение артефактов.

## Требования

- Windows 10/11
- Docker Desktop с включённым WSL 2 backend
- Docker Compose v2
- Self-hosted GitHub Actions Runner с меткой `self-hosted`

## Локальный запуск

1. Создайте локальный файл `.env` по примеру `.env.example`.
2. Запустите:

```powershell
docker compose up -d --build
docker compose ps
```

3. Проверьте приложение: http://localhost:3000/health
4. Проверьте количество записей: http://localhost:3000/api/items/count

## GitHub Secrets

Добавьте в Settings → Secrets and variables → Actions следующие secrets:

- DB_HOST = db
- DB_PORT = 5432
- DB_NAME = myapp
- DB_USER = app_user
- DB_PASSWORD = придумайте надёжный пароль
- APP_PORT = 3000
- APP_SECRET = случайная длинная строка
- API_KEY = случайная длинная строка

Не публикуйте значения секретов и не коммитьте настоящий файл `.env`.

## Workflow

Workflow `.github/workflows/deploy-and-test.yml` запускается вручную или при push в ветку `main`. Он использует self-hosted runner, создаёт .env из GitHub Secrets, запускает Compose, проверяет приложение и БД и загружает отчёты/логи как artifacts.
