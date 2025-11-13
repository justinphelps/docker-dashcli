current_dir:=$(shell dirname $(realpath $(firstword $(MAKEFILE_LIST))))


DASH_VERSION:=7.0.0.2497

.PHONY: all

target: all

deps:
	wget -c https://download.amd.com/software/dashcli_$(DASH_VERSION)_amd64.deb -O dashcli-$(DASH_VERSION)_amd64.deb

docker-build: deps
	DOCKER_BUILDKIT=1 docker build --platform linux/amd64 -t dashcli:$(DASH_VERSION) -f Dockerfile --build-arg DASH_VERSION=$(DASH_VERSION) .
	docker tag dashcli:$(DASH_VERSION) dashcli:latest

all: docker-build
