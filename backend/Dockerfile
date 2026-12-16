FROM node:24-alpine3.24 AS build

WORKDIR /app

COPY package-lock.json package.json* ./

RUN npm ci && npm cache clean --force

# -------- Production stage ---------

FROM node:24-alpine3.24 AS production

RUN addgroup -S appgroup && adduser -S appuser -G appgroup

RUN apk update && apk upgrade --no-cache && \
    apk --no-cache add dumb-init

WORKDIR /app

COPY --from=build /app/node_modules ./node_modules
COPY src/ ./src/

USER appuser

EXPOSE 5000

ENTRYPOINT [ "dumb-init", "--" ]
CMD ["node", "src/index.js"]

