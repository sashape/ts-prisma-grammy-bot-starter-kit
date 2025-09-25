# Этап сборки
FROM node:22-alpine AS builder

WORKDIR /app

COPY package.json pnpm-lock.yaml ./
RUN npm install -g pnpm && pnpm install

COPY . .

RUN pnpm build

# Этап запуска
FROM node:22-alpine

WORKDIR /app

RUN apk add --no-cache ffmpeg \
    && npm install -g pm2 pnpm

COPY package.json pnpm-lock.yaml ./
RUN pnpm install --prod

COPY prisma ./prisma

RUN pnpm prisma generate

COPY --from=builder /app/dist ./dist
COPY ecosystem.config.cjs .

CMD ["pm2-runtime", "start", "ecosystem.config.cjs"]

