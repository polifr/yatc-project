export ECLIPSE_TEMURIN_VERSION := 25-jre
export KAFKA_VERSION := 4.3.2
export KEYCLOAK_VERSION := 26.8.2
export MAVEN_VERSION := 3-eclipse-temurin-25
export NGINX_VERSION := 1.31-alpine-slim
export NODE_VERSION := 26-alpine
export POSTGRES_VERSION := 18.7-alpine
export REDIS_VERSION := 8-alpine

COMPOSE := docker compose -f docker-compose-basic.yaml

ifneq ($(filter with-backend,$(MAKECMDGOALS)),)
COMPOSE += -f docker-compose-backend.yaml
endif

ifneq ($(filter with-frontend,$(MAKECMDGOALS)),)
COMPOSE += -f docker-compose-frontend.yaml
endif

with-backend:
	@:

with-frontend:
	@:

start-basic:
	$(COMPOSE) \
		up -d --build --wait

stop-basic:
	$(COMPOSE) \
		stop

reset-basic:
	$(COMPOSE) \
		down -v

clean-all:
	$(COMPOSE) \
		-f docker-compose-backend.yaml \
		-f docker-compose-frontend.yaml \
		down -v


create-certificates:
	mkdir -p yatc-nginx-proxy/certs
	openssl req \
	    -x509 \
	    -newkey ec \
		-pkeyopt ec_paramgen_curve:P-384 \
	    -sha384 \
	    -days 90 \
	    -nodes \
	    -keyout yatc-nginx-proxy/certs/yatc.local.key \
	    -out yatc-nginx-proxy/certs/yatc.local.crt \
	    -subj "/CN=yatc-site" \
	    -addext "subjectAltName=DNS:yatc-site" \
	    -addext "basicConstraints=critical,CA:FALSE" \
	    -addext "keyUsage=digitalSignature" \
	    -addext "extendedKeyUsage=serverAuth"
