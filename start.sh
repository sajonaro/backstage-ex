#!/usr/bin/env bash
set -e

if [ -f .env ]; then
    export $(cat .env | xargs)
fi


docker compose up --build --detach