#!/bin/bash

cd "$(git rev-parse --show-toplevel)"

echo "Adding connections"
# localstack
docker compose run --rm airflow-cli connections add \
  --conn-type "aws" \
  --conn-extra '{
        "aws_access_key_id": "dummy",
        "aws_secret_access_key": "dummy",
        "region_name": "ap-northeast-1",
        "endpoint_url": "http://localstack:4566"
    }' \
  aws_default

echo "Adding variables"
# variables/ is not mounted by docker-compose.yaml, so mount it only for the import.
# Only *.json is imported. *.json.example files are templates and are skipped.
for path in variables/*.json
do
  [ -e "${path}" ] || continue
  echo "${path}"
  docker compose run --rm \
    -v "${PWD}/variables:/opt/airflow/variables:ro" \
    airflow-cli variables import "/opt/airflow/${path}"
done
