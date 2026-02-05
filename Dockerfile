# Playground Piano — Docker image
# Supports: development (default) and production build

# ========== Stage 1: Base with Node ==========
FROM node:20-alpine AS base
WORKDIR /app

# ========== Stage 2: Dependencies ==========
FROM base AS deps
COPY package.json package-lock.json* ./
RUN npm ci

# ========== Stage 3: Development ==========
FROM base AS development
COPY --from=deps /app/node_modules ./node_modules
COPY . .
EXPOSE 5173
ENV NODE_ENV=development
CMD ["npm", "run", "dev"]

# ========== Stage 4: Build ==========
FROM base AS builder
COPY --from=deps /app/node_modules ./node_modules
COPY . .
RUN npm run build

# ========== Stage 5: Production (serve static files) ==========
FROM nginx:alpine AS production
COPY --from=builder /app/dist /usr/share/nginx/html
COPY nginx.conf /etc/nginx/conf.d/default.conf
EXPOSE 80
CMD ["nginx", "-g", "daemon off;"]
