-include .env
export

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

update:
	docker pull eclipse-temurin:${ECLIPSE_TEMURIN_VERSION}
	docker pull apache/kafka:${KAFKA_VERSION}
	docker pull quay.io/keycloak/keycloak:${KEYCLOAK_VERSION}
	docker pull maven:${MAVEN_VERSION}
	docker pull nginx:${NGINX_VERSION}
	docker pull node:${NODE_VERSION}
	docker pull postgres:${POSTGRES_VERSION}
	docker pull redis:${REDIS_VERSION}
	docker pull zaproxy/zap-stable:${ZAP_PROXY_VERSION}
	docker image prune -f

start-basic:
	$(COMPOSE) \
		up -d --build --wait

stop-basic:
	$(COMPOSE) \
		stop

reset-basic:
	$(COMPOSE) \
		down -v

start-all:
	$(COMPOSE) \
		-f docker-compose-backend.yaml \
		-f docker-compose-frontend.yaml \
		-f docker-compose-microservices.yaml \
		up -d --build --wait

clean-all:
	$(COMPOSE) \
		-f docker-compose-backend.yaml \
		-f docker-compose-frontend.yaml \
		-f docker-compose-microservices.yaml \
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
