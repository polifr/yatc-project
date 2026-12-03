export REDIS_VERSION := 8-alpine

COMPOSE := docker compose \
	-f docker-compose-common.yaml \
	-f ../yatc-redis/compose/docker-compose-redis.yaml

start-basic:
	$(COMPOSE) \
		up -d --build --wait

stop-basic:
	$(COMPOSE) \
		stop

reset-basic:
	$(COMPOSE) \
		down -v
