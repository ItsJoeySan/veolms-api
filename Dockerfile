# ---------- Builder ----------
FROM node:24-alpine AS builder

WORKDIR /app

RUN npm install -g @typescript/native-preview

COPY package*.json ./

RUN npm ci

COPY . .

RUN npm run build

# ---------- Runtime ----------
FROM node:24-alpine

WORKDIR /app

RUN apk add --no-cache wget
ENV NODE_ENV=production

COPY package*.json ./

RUN npm ci --omit=dev

COPY --from=builder /app/dist ./dist

EXPOSE 4000

RUN addgroup -S appgroup && \
    adduser -S appuser -G appgroup

USER appuser



HEALTHCHECK --interval=5s \

            --timeout=3s \

            --start-period=10s \

            --retries=5 \

CMD ["wget", "--quiet", "--tries=1", "--spider", "http://localhost:4000/health"]

CMD ["node", "dist/index.js"]
