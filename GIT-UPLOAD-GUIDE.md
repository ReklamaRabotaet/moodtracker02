# Руководство по загрузке MoodTracker в Git

## Вариант 1: Загрузка архива (Рекомендуется)

### Шаг 1: Распаковать архив
```bash
tar -xzf moodtracker-backup-20251002-194621.tar.gz
cd moodtracker
```

### Шаг 2: Инициализировать Git репозиторий
```bash
git init
git add .
git commit -m "Initial commit: MoodTracker sentiment analytics dashboard"
```

### Шаг 3: Подключить к удалённому репозиторию
```bash
# GitHub
git remote add origin https://github.com/username/moodtracker.git
git branch -M main
git push -u origin main

# GitLab
git remote add origin https://gitlab.com/username/moodtracker.git
git push -u origin main

# Bitbucket
git remote add origin https://bitbucket.org/username/moodtracker.git
git push -u origin main
```

## Вариант 2: Применить патч к существующему репозиторию

Если у вас уже есть репозиторий:

```bash
# Применить все изменения
git apply backups/moodtracker-changes.patch

# Закоммитить
git add .
git commit -m "Update: ML analysis improvements and export features"
git push
```

## Вариант 3: Клонирование из Replit

Если проект уже в Replit:

```bash
# Получить Git URL из Replit
# Tools → Shell → выполнить:
git remote -v

# Клонировать к себе
git clone <REPLIT_GIT_URL>
```

## Структура репозитория

```
moodtracker/
├── client/                  # React Frontend
│   ├── src/
│   │   ├── components/     # UI компоненты
│   │   ├── pages/          # Страницы приложения
│   │   └── lib/            # Утилиты
├── server/                  # Express Backend
│   ├── routes.ts           # API маршруты
│   ├── banki-storage.ts    # Работа с БД
│   └── analysis.ts         # ML анализ
├── shared/                  # Общие типы
│   └── schema.ts           # Drizzle схема
├── backups/                 # Бекапы
│   ├── reviews_data.sql    # База данных (4,547 отзывов)
│   └── *.patch             # Git патчи
├── docker-compose.yml       # Docker развёртывание
├── Dockerfile              # Docker образ
└── package.json            # Зависимости

```

## Важные файлы для .gitignore

Убедитесь что `.gitignore` содержит:

```gitignore
node_modules
.env
.env.local
*.log
dist
.replit
replit.nix
backups/*.tar.gz
mood-tracker.db
```

## Секреты и переменные окружения

⚠️ **НЕ коммитьте секреты!**

Создайте `.env.example`:

```env
# Database
DATABASE_URL=postgresql://user:password@localhost:5432/bankreviewer
BANKI_DATABASE_URL=postgresql://user:password@localhost:5432/bankreviewer
REVIEWS_TABLE=reviews_new

# ML API
MLAPI=https://fastapi-review-app-v3.onrender.com/

# Session
SESSION_SECRET=change-me-to-random-string

# Environment
NODE_ENV=production
```

Для деплоя создайте `.env` с реальными значениями.

## Полезные команды

### Локальная разработка
```bash
npm install
npm run dev
```

### Docker
```bash
docker-compose up -d
```

### База данных
```bash
# Импорт
psql -U postgres bankreviewer < backups/reviews_data.sql

# Экспорт
pg_dump -U postgres bankreviewer > backup.sql
```

## GitHub Actions CI/CD (опционально)

Создайте `.github/workflows/deploy.yml`:

```yaml
name: Deploy MoodTracker

on:
  push:
    branches: [ main ]

jobs:
  deploy:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v3
      - uses: actions/setup-node@v3
        with:
          node-version: 20
      - run: npm ci
      - run: npm run build
      - run: npm test
```

## Контрибьюция

1. Fork репозитория
2. Создать feature branch (`git checkout -b feature/amazing`)
3. Commit изменений (`git commit -m 'Add amazing feature'`)
4. Push в branch (`git push origin feature/amazing`)
5. Открыть Pull Request

## Лицензия

MIT License - см. LICENSE файл

## Команда

**"Сам решууу"** - ЛЦТ Хакатон, Задача 6

Sentiment Analytics Dashboard для Газпромбанк
