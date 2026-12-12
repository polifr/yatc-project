COMMON_MK_DIR := $(abspath $(dir $(lastword $(MAKEFILE_LIST)))/..)
ENV_FILE      ?= $(COMMON_MK_DIR)/../.env

MODULE_DIR := $(notdir $(realpath $(CURDIR)/..))
IMAGE_NAME ?= yatc/$(MODULE_DIR)
IMAGE_TAG  ?= latest

SERVICE      ?= $(MODULE_DIR)
COMPOSE_FILE ?= docker-compose.yaml
COMPOSE      ?= docker compose --env-file $(ENV_FILE) -f $(COMPOSE_FILE)

.PHONY: build run clean up down

build:
	docker build -f ../Dockerfile.compose -t $(IMAGE_NAME):$(IMAGE_TAG) ..

run:
	docker run --rm -it $(IMAGE_NAME):$(IMAGE_TAG)

clean:
	docker rmi $(IMAGE_NAME):$(IMAGE_TAG)

up: build
	$(COMPOSE) up -d --no-deps --force-recreate $(SERVICE)

down:
	$(COMPOSE) rm -sf $(SERVICE)
