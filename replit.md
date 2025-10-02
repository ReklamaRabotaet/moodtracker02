# Overview

This project is a sentiment analytics dashboard (MoodTracker) for Gazprombank, designed to analyze customer reviews and feedback for various financial products. It provides comprehensive sentiment analysis, topic classification, trend tracking, and data visualization to understand customer sentiment patterns over time. The application aims to offer deep insights into customer opinions on products like credit cards, deposits, and auto loans.

The system features a React frontend and an Express.js backend. It integrates with a specialized ML API for banking-specific sentiment analysis and topic classification in Russian, identifying sentiments as "положительно" (positive), "нейтрально" (neutral), or "отрицательно" (negative) and classifying topics such as "Кредитные карты," "Вклады," and "Автокредиты."

# User Preferences

Preferred communication style: Simple, everyday language.

# System Architecture

## Frontend Architecture
- **Framework**: React 18 with TypeScript
- **Routing**: Wouter
- **State Management**: TanStack Query
- **UI Framework**: Radix UI components with shadcn/ui design system
- **Styling**: Tailwind CSS with CSS variables
- **Build Tool**: Vite

## Backend Architecture
- **Runtime**: Node.js with Express.js
- **Language**: TypeScript with ES modules
- **API Design**: RESTful endpoints
- **Error Handling**: Centralized middleware
- **Authentication**: Session-based with PostgreSQL session storage

## Data Storage
- **Database**: PostgreSQL (BankiReviewer production database)
- **Connection**: Uses `BANKI_DATABASE_URL` secret (fallback to `DATABASE_URL`)
- **ORM**: Drizzle ORM
- **Cloud Database**: Neon Database (serverless PostgreSQL)
- **Migrations**: Drizzle Kit

## Database Schema
- **Entities**: Users, Products, Reviews, Sentiment Metrics
- **Reviews Table**: Dynamically configured via `REVIEWS_TABLE` environment variable
  - Current: `reviews_new` (6,787 reviews from fresh parsing)
  - Previous: `reviews` (114,282 legacy reviews)
  - Switch tables by updating the `REVIEWS_TABLE` secret in Replit
- **Reviews**: Include sentiment values ("положительно", "нейтрально", "отрицательно") and topics as `jsonb` arrays or derived from `service_category` and `grade` fields.
- **Sentiment Calculation**: Uses a 1-5 `grade` field (4-5 positive, 3 neutral, 1-2 negative).
- **Categories**: Sourced from a `classes` table with English IDs (`class_name`) and Russian labels (`class_label_ru`).
- **Performance Optimization**: 
  - Partial index on `bank_name`: `idx_reviews_bank_name_not_null`
  - Indexes on frequently filtered fields: `date_create`, `grade`, `service_category`
  - In-memory caching: Products (5 min TTL), Categories (10 min TTL)
  - Query optimization: ~100ms first request, <1ms cached requests

## API Structure
- **Endpoints**: `/api/dashboard/overview`, `/api/products`, `/api/dashboard/product-sentiments`, `/api/dashboard/sentiment-trends`, `/api/dashboard/review-volume`, `/api/predict`, `/api/reviews`, `/api/reviews/analyze`, `/api/categories`, `/api/upload`.
- **Filtering**: All dashboard endpoints support date range, product, sentiment, and category filtering.
- **ML Analysis**: `/api/reviews/analyze` endpoint accepts array of review IDs and returns ML-powered topic clustering and sentiment analysis results.
- **Import**: `/api/upload` endpoint accepts JSON/CSV/Excel files, processes reviews through ML API for multi-label classification, and returns sentiment and topics for each review.

## Development Environment
- **Development Server**: Vite with Express.js integration
- **Type Checking**: TypeScript
- **Path Aliases**: Configured for clean code organization

# External Dependencies

## Database Services
- **Neon Database**: Serverless PostgreSQL hosting
- **Drizzle ORM**: Type-safe database toolkit

## UI and Styling Libraries
- **Radix UI**: Headless UI components
- **Tailwind CSS**: Utility-first CSS framework
- **Lucide React**: Icon library
- **Recharts**: Declarative charting library

## State Management and Data Fetching
- **TanStack Query**: Server state management
- **React Hook Form**: Form state management
- **Zod**: Runtime type validation

## Development and Build Tools
- **Vite**: Frontend build tool
- **TypeScript**: Static type checking
- **ESBuild**: JavaScript bundler
- **PostCSS**: CSS processing

## ML and Analytics Services
- **ML API**: Banking-specific sentiment analysis and topic classification for Russian language
  - Configured via `MLAPI` secret (fallback: `ML_API_URL` or default URL)
  - Default: https://fastapi-review-app-v3.onrender.com/
  - Note: may experience cold start delays on Render.com free tier
  - **Analysis Page**: Interactive UI at `/analysis` allows selecting up to 50 reviews for batch ML analysis
    - Returns topic clusters (e.g., "Дебетовые карты", "Реструктуризация") 
    - Provides sentiment analysis with confidence scores for each review
    - Processing time: ~10-30 seconds for multiple reviews depending on ML API availability
  - **Import Page**: UI at `/import` allows uploading JSON/CSV/Excel files with review text
    - Supports JSON format: `{ "data": [{"id": 1, "text": "..."}] }` or plain arrays
    - Batch processing: processes reviews in batches of 250 for optimal performance
    - Live timer: shows elapsed time in MM:SS format during processing
    - Returns sentiment (positive/neutral/negative) with confidence % and topic tags for each review
    - Saves to database only if `productId` is provided in review data
    - Processing time: ~1-2 minutes for 250 reviews (optimized batch processing)