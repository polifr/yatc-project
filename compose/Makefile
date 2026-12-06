export KEYCLOAK_VERSION := 26.8.2
export REDIS_VERSION := 8-alpine
export NGINX_VERSION := 1.31-alpine-slim

COMPOSE := docker compose \
	-f docker-compose-common.yaml \
	-f ../yatc-keycloak/compose/docker-compose-keycloak.yaml \
	-f ../yatc-redis/compose/docker-compose-redis.yaml \
	-f ../gw-spring-cloud/compose/docker-compose-gw-spring-gateway.yaml

start-basic:
	$(COMPOSE) \
		up -d --build --wait

stop-basic:
	$(COMPOSE) \
		stop

reset-basic:
	$(COMPOSE) \
		down -v

create-certificates:
	mkdir -p yatc-nginx-proxy/certs
	openssl req \
	    -x509 \
	    -newkey rsa:2048 \
	    -sha256 \
	    -days 825 \
	    -nodes \
	    -keyout yatc-nginx-proxy/certs/yatc.local.key \
	    -out yatc-nginx-proxy/certs/yatc.local.crt \
	    -subj "/CN=yatc-site" \
	    -addext "subjectAltName=DNS:yatc-site" \
	    -addext "basicConstraints=critical,CA:FALSE" \
	    -addext "keyUsage=digitalSignature,keyEncipherment" \
	    -addext "extendedKeyUsage=serverAuth"
