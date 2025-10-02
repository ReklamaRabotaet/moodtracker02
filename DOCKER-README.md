# MoodTracker - Docker Deployment

## Быстрый запуск

### 1. Предварительные требования
- Docker 20.10+
- Docker Compose 2.0+

### 2. Запуск приложения

```bash
# Клонировать или распаковать архив
tar -xzf moodtracker-backup-*.tar.gz
cd moodtracker

# Запустить с помощью Docker Compose
docker-compose up -d

# Проверить статус
docker-compose ps

# Открыть в браузере
http://localhost:5000
```

### 3. Просмотр логов

```bash
# Логи приложения
docker-compose logs -f app

# Логи базы данных
docker-compose logs -f postgres
```

### 4. Остановка

```bash
# Остановить контейнеры
docker-compose down

# Остановить и удалить данные
docker-compose down -v
```

## Конфигурация

### Переменные окружения

Измените в `docker-compose.yml`:

- `POSTGRES_PASSWORD` - пароль базы данных
- `SESSION_SECRET` - секрет для сессий (обязательно измените!)
- `MLAPI` - URL ML API для анализа
- `REVIEWS_TABLE` - таблица отзывов (reviews_new)

### Порты

- **5000** - Веб-интерфейс приложения
- **5432** - PostgreSQL (можно отключить для безопасности)

## Структура

```
moodtracker/
├── docker-compose.yml    # Конфигурация Docker
├── Dockerfile           # Образ приложения
├── backups/
│   └── reviews_data.sql # Экспорт базы данных
├── client/              # Frontend React
├── server/              # Backend Express
└── shared/              # Общие типы
```

## Импорт базы данных

База данных автоматически импортируется при первом запуске из файла:
`backups/reviews_data.sql`

Данные включают 4,547 отзывов из таблицы `reviews_new`.

## Безопасность в Production

⚠️ **Важно для продакшена:**

1. Измените пароли в `docker-compose.yml`
2. Используйте HTTPS (Nginx + Let's Encrypt)
3. Настройте firewall (закройте порт 5432)
4. Регулярно делайте бекапы базы данных
5. Обновите `SESSION_SECRET` на случайную строку

## Бекап и восстановление

### Создать бекап

```bash
docker exec moodtracker-db pg_dump -U postgres bankreviewer > backup.sql
```

### Восстановить бекап

```bash
cat backup.sql | docker exec -i moodtracker-db psql -U postgres bankreviewer
```

## Масштабирование

Для высоконагруженных систем:

1. Используйте внешнюю PostgreSQL (например, AWS RDS)
2. Настройте Nginx как reverse proxy
3. Запустите несколько инстансов приложения
4. Используйте Redis для сессий

## Поддержка

- **База данных:** PostgreSQL 15
- **ML API:** https://fastapi-review-app-v3.onrender.com/
- **Node.js:** 20 LTS
- **Данные:** 4,547 отзывов Газпромбанк
