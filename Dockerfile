# Dockerfile
FROM node:20-alpine AS builder
WORKDIR /app
ENV NODE_ENV=production
# install build deps
RUN apk add --no-cache python3 make g++
COPY package.json package-lock.json ./
RUN npm ci --production=false
COPY . .
RUN npm run build

FROM node:20-alpine AS runner
WORKDIR /app
ENV NODE_ENV=production
# Create non-root user
RUN addgroup -S app && adduser -S -G app app
COPY --from=builder /app/package.json /app/package-lock.json ./
# The guide copies node_modules, but it's better to install production dependencies directly
# COPY --from=builder /app/node_modules ./node_modules
RUN npm ci --production
COPY --from=builder /app/dist ./dist
USER app
EXPOSE 4000
HEALTHCHECK --interval=30s --timeout=3s CMD wget -qO- http://localhost:4000/health || exit 1
CMD ["node", "dist/index.js"]
