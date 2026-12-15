#!/bin/bash

set -e
set -x

docker compose --profile prod pull
docker compose --profile prod up -d --wait --remove-orphans
docker image prune -f
