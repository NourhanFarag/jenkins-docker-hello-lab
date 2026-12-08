
# Stage 1: Builder
FROM node:22-alpine AS builder

WORKDIR /app

COPY hello.js .

RUN node --check hello.js

# Stage 2: Runtime
FROM node:22-alpine

WORKDIR /app

COPY --from=builder /app/hello.js .

EXPOSE 3000

CMD ["node", "hello.js"]
