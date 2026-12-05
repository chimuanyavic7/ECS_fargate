
# ---- Build stage ----
FROM node:20-alpine AS build

WORKDIR /app

COPY package.json package-lock.json ./

RUN npm ci --omit=dev \
    && npm cache clean --force


# ---- Production stage ----
FROM node:20-alpine AS production

ENV NODE_ENV=production

# Create non-root application user
RUN addgroup -S appgroup \
    && adduser -S appuser -G appgroup

# Install process manager
RUN apk add --no-cache dumb-init

WORKDIR /app

# Copy production dependencies
COPY --from=build --chown=appuser:appgroup \
    /app/node_modules ./node_modules

# Copy application source
COPY --chown=appuser:appgroup src/ ./src/

# Copy AWS RDS CA certificate bundle
COPY --chown=appuser:appgroup \
    certs/eu-central-1-bundle.pem \
    /app/certs/eu-central-1-bundle.pem

# Verify certificate exists
RUN test -s /app/certs/eu-central-1-bundle.pem

# Run as non-root user
USER appuser

EXPOSE 5000

ENTRYPOINT ["dumb-init", "--"]

CMD ["node", "src/index.js"]
#
