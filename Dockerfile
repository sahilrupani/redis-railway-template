FROM redis:7.4-alpine

EXPOSE 6379

ENV REDIS_USERNAME=default \
    REDIS_HOST=localhost \
    REDIS_PORT=6379

# Require a password provided via REDIS_PASSWORD
CMD ["sh", "-c", "if [ -z \"$REDIS_PASSWORD\" ]; then echo \"ERROR: REDIS_PASSWORD is required\" >&2; exit 1; fi; REDIS_USERNAME=\"${REDIS_USERNAME:-default}\"; REDIS_HOST=\"${REDIS_HOST:-localhost}\"; REDIS_PORT=\"${REDIS_PORT:-6379}\"; if [ -z \"$REDIS_URL\" ]; then export REDIS_URL=\"redis://${REDIS_USERNAME}:${REDIS_PASSWORD}@${REDIS_HOST}:${REDIS_PORT}\"; echo \"REDIS_URL=$REDIS_URL\"; fi; exec redis-server --appendonly yes --requirepass \"$REDIS_PASSWORD\" --bind 0.0.0.0"]
