COMPOSE_MAIN_DIR := $(abspath $(dir $(lastword $(MAKEFILE_LIST)))/..)
ENV_FILE         ?= $(COMPOSE_MAIN_DIR)/.env

MODULE_DIR := $(notdir $(realpath $(CURDIR)/..))
IMAGE_NAME ?= yatc/$(MODULE_DIR)
IMAGE_TAG  ?= latest

SERVICE      ?= $(MODULE_DIR)
COMPOSE_FILE ?= docker-compose.yaml
COMPOSE      ?= docker compose --env-file $(ENV_FILE) -f $(COMPOSE_FILE)

.PHONY: build run clean up down

-include ${ENV_FILE}
export

build:
	docker build -f ../Dockerfile.distroless \
		$(foreach v,$(BUILD_ARGS_NAMES),--build-arg $(v)) \
		-t $(IMAGE_NAME):$(IMAGE_TAG) ..

clean:
	docker rmi $(IMAGE_NAME):$(IMAGE_TAG)

add: build
	$(COMPOSE) up -d --no-deps --force-recreate $(SERVICE)

remove:
	$(COMPOSE) down -v
