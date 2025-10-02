# 🚀 Быстрый старт с бекапами MoodTracker

## 📦 Что создано

### 1. Полный архив приложения
📁 **Файл:** `backups/moodtracker-backup-final.tar.gz` (4.6 MB)  
✅ Включает: весь код, Docker файлы, документацию, базу данных

### 2. База данных PostgreSQL
📁 **Файл:** `backups/reviews_data.sql` (20 MB)  
✅ 4,547 отзывов Газпромбанк из таблицы reviews_new

### 3. Docker развёртывание
📁 **Файлы:** 
- `docker-compose.yml` - конфигурация сервисов
- `Dockerfile` - образ приложения  
- `DOCKER-README.md` - подробные инструкции

### 4. Git загрузка
📁 **Файлы:**
- `backups/moodtracker-changes.patch` - патч с изменениями
- `GIT-UPLOAD-GUIDE.md` - руководство по загрузке

---

## ⚡ 3 способа запуска

### Способ 1: Локальный запуск (Node.js)

```bash
# Распаковать архив
tar -xzf backups/moodtracker-backup-final.tar.gz

# Установить зависимости
npm install

# Настроить переменные окружения
cp .env.example .env
# Отредактируйте .env файл с реальными данными

# Импортировать базу данных
psql -U postgres -d bankreviewer < backups/reviews_data.sql

# Запустить приложение
npm run dev

# Открыть в браузере: http://localhost:5000
```

### Способ 2: Docker (рекомендуется для продакшена)

```bash
# Распаковать архив
tar -xzf backups/moodtracker-backup-final.tar.gz

# Запустить с Docker Compose
docker-compose up -d

# Проверить статус
docker-compose ps

# Открыть в браузере: http://localhost:5000

# Логи
docker-compose logs -f app

# Остановка
docker-compose down
```

### Способ 3: Загрузка в Git

```bash
# Распаковать архив
tar -xzf backups/moodtracker-backup-final.tar.gz

# Инициализировать Git
git init
git add .
git commit -m "Initial commit: MoodTracker dashboard"

# Подключить удалённый репозиторий
git remote add origin https://github.com/ваш-username/moodtracker.git
git push -u origin main
```

---

## 📂 Структура бекапов

```
backups/
├── moodtracker-backup-final.tar.gz  # Полный архив (4.6 MB)
├── reviews_data.sql                            # База данных (20 MB)
├── moodtracker-changes.patch                   # Git патч (2,065 строк)
├── BACKUP-INVENTORY.md                         # Инвентарь всех файлов
└── DOCKER-README.md                            # Docker инструкции

Корневые файлы:
├── docker-compose.yml     # Docker конфигурация
├── Dockerfile            # Docker образ
├── .env.example          # Пример переменных окружения
└── GIT-UPLOAD-GUIDE.md   # Git инструкции
```

---

## 🔐 Важно для безопасности

⚠️ **Перед продакшеном измените:**

1. **SESSION_SECRET** в .env - случайная строка
2. **Пароли PostgreSQL** в docker-compose.yml
3. **Добавьте HTTPS** через Nginx или Cloudflare
4. **Закройте порт 5432** в production (доступ только внутри Docker)

---

## ✅ Проверка целостности

### Проверить архив
```bash
tar -tzf backups/moodtracker-backup-final.tar.gz | wc -l
# Должно быть: 118 файлов
```

### Проверить SQL дамп
```bash
wc -l backups/reviews_data.sql
# Должно быть: 67,709 строк
```

### Проверить патч
```bash
git apply --check backups/moodtracker-changes.patch
# Без ошибок = всё ОК
```

---

## 📊 Что включено

### Функциональность
- ✅ Dashboard с метриками sentiment
- ✅ ML анализ отзывов (кластеризация + sentiment)
- ✅ Импорт/Экспорт CSV/XLSX
- ✅ Фильтры по продуктам, датам, категориям
- ✅ 4,547 реальных отзывов Газпромбанк
- ✅ Адаптивный дизайн + тёмная тема

### Технологии
- **Frontend:** React 18, TypeScript, Tailwind, shadcn/ui
- **Backend:** Node.js 20, Express.js, Drizzle ORM
- **Database:** PostgreSQL 15
- **ML:** FastAPI интеграция для sentiment анализа

---

## 🆘 Помощь и поддержка

### Проблемы с запуском?

**Node.js версия:**
```bash
node --version  # Должно быть v20+
npm --version   # Должно быть v9+
```

**PostgreSQL не запускается:**
```bash
# Проверить статус
sudo systemctl status postgresql

# Перезапустить
sudo systemctl restart postgresql
```

**Docker проблемы:**
```bash
# Очистить и пересобрать
docker-compose down -v
docker-compose build --no-cache
docker-compose up -d
```

### Контакты
- **Команда:** "Сам решууу"
- **Хакатон:** ЛЦТ, Задача 6
- **Проект:** MoodTracker для Газпромбанк

---

## 📝 Дополнительная документация

- 📘 **DOCKER-README.md** - Полная Docker инструкция
- 📗 **GIT-UPLOAD-GUIDE.md** - Руководство по Git
- 📙 **BACKUP-INVENTORY.md** - Полный инвентарь бекапов

---

**Всё готово к развёртыванию!** 🎉

Выберите любой из 3 способов запуска выше и следуйте инструкциям.
