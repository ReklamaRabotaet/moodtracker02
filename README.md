# MoodTracker 📊

**Sentiment Analytics Dashboard для Газпромбанк**

Дашборд для анализа отзывов клиентов банка с визуализацией настроений, трендов и детальной статистикой по продуктам.

> 🏆 Разработано для **ЛЦТ Хакатон** (задание 6) командой **"Сам решууууу"**

## 🎯 Основные возможности

- 📈 **Аналитика настроений** - автоматический анализ тональности отзывов (положительные, нейтральные, отрицательные)
- 🔍 **Детальная статистика** - разбивка по категориям продуктов (Кредитные карты, Вклады, Автокредиты, Ипотека и др.)
- 📊 **Визуализация трендов** - динамика настроений и объема отзывов во времени
- 🎨 **Современный UI** - адаптивный дизайн с поддержкой темной темы
- 🌐 **Мультиязычность** - интерфейс на русском и английском языках
- 🔐 **Безопасность** - защищенное подключение к базе данных

## 📊 Данные

- **Источник**: BankiReviewer Database
- **Объем**: 133,652 отзыва (12,489 уникальных)
- **Категории**: 11+ категорий банковских продуктов
- **Период**: Актуальные данные с банковских порталов

## 🛠 Технологический стек

### Frontend
- **React 18** + TypeScript
- **Tailwind CSS** - стилизация
- **Radix UI** + **shadcn/ui** - UI компоненты
- **Recharts** - визуализация данных
- **TanStack Query** - управление состоянием
- **Wouter** - роутинг

### Backend
- **Node.js** + **Express**
- **TypeScript** - типизация
- **Drizzle ORM** - работа с БД
- **Neon Database** - serverless PostgreSQL

### Инструменты
- **Vite** - сборка
- **ESBuild** - оптимизация

## 🚀 Быстрый старт

### Требования
- Node.js 18+
- PostgreSQL база данных (рекомендуется Neon)

### Установка

1. Клонируйте репозиторий:
```bash
git clone https://github.com/ваш-username/moodtracker.git
cd moodtracker
```

2. Установите зависимости:
```bash
npm install
```

3. Настройте переменные окружения:

Создайте файл `.env` в корне проекта:

```env
# База данных BankiReviewer (обязательно)
BANKI_DATABASE_URL=postgresql://user:password@host/bankireviewer?sslmode=require

# Или используйте DATABASE_URL как fallback
DATABASE_URL=postgresql://user:password@host/database?sslmode=require

# Секрет для сессий
SESSION_SECRET=your-random-secret-key-here

# (Опционально) API ключ для ML анализа
GEMINI_API_KEY=your-gemini-api-key
```

4. Запустите приложение:
```bash
npm run dev
```

Откройте [http://localhost:5000](http://localhost:5000) в браузере.

## 📦 Развертывание на Production

### Через Replit Deployments

1. Откройте проект в Replit
2. Нажмите кнопку **Deploy** → **Production**
3. В **Settings** → **Environment Variables** добавьте:
   - `BANKI_DATABASE_URL` - connection string к базе BankiReviewer
   - `SESSION_SECRET` - случайная строка для сессий
   - `GEMINI_API_KEY` (опционально) - для ML анализа

4. Сохраните и deployment автоматически перезапустится

### Важно для Production
⚠️ **Обязательно настройте `BANKI_DATABASE_URL`** - без этого дашборд покажет нули!

База должна содержать:
- Таблица `reviews` с колонками: `review_id`, `bank_name`, `text`, `grade`, `service_category`, `date_create`
- Таблица `classes` с категориями продуктов

## 📁 Структура проекта

```
moodtracker/
├── client/                 # Frontend React приложение
│   ├── src/
│   │   ├── components/    # UI компоненты
│   │   │   ├── dashboard/ # Дашборд компоненты
│   │   │   ├── layout/    # Навигация, футер
│   │   │   └── ui/        # shadcn компоненты
│   │   ├── pages/         # Страницы
│   │   ├── lib/           # Утилиты
│   │   └── i18n/          # Переводы (ru/en)
├── server/                 # Backend Express сервер
│   ├── routes.ts          # API endpoints
│   ├── banki-storage.ts   # Логика работы с БД
│   └── banki-db.ts        # Подключение к БД
├── shared/                 # Общие типы
│   └── schema.ts          # TypeScript схемы
└── package.json           # Зависимости
```

## 🎨 Алгоритм анализа настроений

Тональность определяется на основе оценки `grade` (1-5):
- **Положительные**: оценка 4-5
- **Нейтральные**: оценка 3
- **Отрицательные**: оценка 1-2

Общий балл = % положительных - % отрицательных

## 🌐 API Endpoints

- `GET /api/dashboard/overview` - общая статистика
- `GET /api/dashboard/product-sentiments` - разбивка по продуктам
- `GET /api/dashboard/sentiment-trends` - тренды настроений
- `GET /api/dashboard/review-volume` - объем отзывов
- `GET /api/categories` - список категорий
- `GET /api/reviews` - список отзывов с фильтрацией

Все endpoints поддерживают фильтры:
- `startDate` / `endDate` - период
- `categoryIds[]` - категории
- `sentiment` - тональность

## 🏗 Разработка

### Команды разработки
```bash
npm run dev          # Запуск dev сервера
npm run build        # Сборка для production
npm run db:push      # Синхронизация схемы БД
```

### Добавление новых категорий
Категории управляются через таблицу `classes` в БД:
```sql
INSERT INTO classes (class_name, class_label_ru, is_active)
VALUES ('new_category', 'Новая Категория', true);
```

## 🐛 Решение проблем

### Проблема: Показываются нули в дашборде
**Решение**: Проверьте что `BANKI_DATABASE_URL` или `DATABASE_URL` указывает на базу с отзывами

### Проблема: Ошибка подключения к БД
**Решение**: Убедитесь что connection string правильный и содержит `?sslmode=require`

### Проблема: Категории не отображаются
**Решение**: Проверьте что таблица `classes` заполнена и `is_active = true`

## 👥 Команда

**Команда "Сам решууууу"** - ЛЦТ Хакатон 2025

## 📄 Лицензия

MIT License - см. файл LICENSE

## 🔗 Ссылки

- [Live Demo](https://pillgrim28.designerproduct.ru/)
- [Replit Project](https://replit.com/@pillgrim28/MoodTracker)
- [BankiReviewer Database](https://github.com/yourusername/banki-reviewer)

---

**Made with ❤️ for ЛЦТ Хакатон**
