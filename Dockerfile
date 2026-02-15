FROM redis:7.4-alpine

EXPOSE 6379

# Require a password provided via REDIS_PASSWORD
CMD ["sh", "-c", "if [ -z \"$REDIS_PASSWORD\" ]; then echo \"ERROR: REDIS_PASSWORD is required\" >&2; exit 1; fi; exec redis-server --appendonly yes --requirepass \"$REDIS_PASSWORD\""]
