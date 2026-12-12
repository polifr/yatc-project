MODULE_DIR := $(notdir $(realpath $(CURDIR)/..))
IMAGE_NAME ?= yatc/$(MODULE_DIR)
IMAGE_TAG  ?= latest

.PHONY: build run clean

build:
	docker build -f ../Dockerfile.compose -t $(IMAGE_NAME):$(IMAGE_TAG) ..

run:
	docker run --rm -it $(IMAGE_NAME):$(IMAGE_TAG)

clean:
	docker rmi $(IMAGE_NAME):$(IMAGE_TAG)
