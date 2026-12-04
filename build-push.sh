#!/usr/bin/env bash

NAME=modfin/securitytxt

docker buildx create --name securitytxt --use
REVISION=$(git rev-parse HEAD)$(git diff --quiet HEAD || echo -dirty)
docker buildx build \
    --label "org.opencontainers.image.revision=${REVISION}" \
    --label "org.opencontainers.image.source=https://github.com/modfin/securitytxt" \
    --label "se.modularfinance.image.path=." \
    --platform linux/amd64,linux/arm64 --tag=${NAME}:latest --push .
docker buildx rm securitytxt