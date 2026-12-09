# Stage 1: Build TypeScript & install all dependencies
FROM node:22-alpine AS builder
WORKDIR /app

COPY package*.json ./
RUN npm ci

COPY tsconfig.json ./
COPY src ./src
RUN npm run build

# Stage 2: Dev runtime image
FROM node:22-alpine AS runner
WORKDIR /app

# Set environment to production
ENV NODE_ENV=dev

# Install ONLY dev dependencies
COPY package*.json ./
RUN npm ci --omit=dev && npm cache clean --force

# Copy compiled JS from the builder stage
COPY --from=builder /app/dist ./dist

# Run as a non-root user for security
USER node

EXPOSE 3000
CMD ["node", "dist/server.js"]


