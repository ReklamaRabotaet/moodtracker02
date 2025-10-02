# Build stage
FROM node:20-alpine AS builder

WORKDIR /app

# Copy package files
COPY package*.json ./

# Install dependencies
RUN npm ci

# Copy source code
COPY . .

# Build the application
# This creates:
# - dist/index.js (backend)
# - dist/public/ (frontend assets from Vite)
RUN npm run build

# Production stage
FROM node:20-alpine

WORKDIR /app

# Copy package files
COPY package*.json ./

# Install production dependencies only
RUN npm ci --only=production

# Copy built application from builder
# dist/ includes both backend (index.js) and frontend (public/)
COPY --from=builder /app/dist ./dist

# Copy drizzle config for potential migrations
COPY --from=builder /app/drizzle.config.ts ./

# Expose port
EXPOSE 5000

# Start the application
CMD ["npm", "start"]
