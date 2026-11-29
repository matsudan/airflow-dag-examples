## Setup for DAGs that use AWS operators and hooks

- Run [LocalStack](https://github.com/localstack/localstack) with Docker

```shell
docker compose -f docker-compose.localstack.yaml up -d
```

### LocalStack

The following resources are created when LocalStack starts.

- S3 bucket name: `sample-bucket`
- SNS topic name: `sample-topic`

### Airflow

#### Variables

- [aws](../../variables/aws.json)

```shell
docker compose run --rm -v "$PWD/variables:/opt/airflow/variables:ro" \
  airflow-cli variables import /opt/airflow/variables/aws.json
```

#### Connection

- aws_default

| Field                 | Value                                                                                                                                       |
|-----------------------|---------------------------------------------------------------------------------------------------------------------------------------------|
| Connection Id         | aws_default                                                                                                                                 |
| Connection Type       | Amazon Web Services                                                                                                                         |
| Description           |                                                                                                                                             |
| AWS Access Key ID     |                                                                                                                                             |
| AWS Secret Access Key |                                                                                                                                             |
| Extra                 | {"aws_access_key_id": "dummy", "aws_secret_access_key": "dummy", "region_name": "ap-northeast-1", "endpoint_url": "http://localstack:4566"} |

```shell
docker compose run --rm airflow-cli connections add 'aws_default' \
    --conn-json '{
      "conn_type": "Amazon Web Services",
      "extra": {
        "aws_access_key_id": "dummy",
        "aws_secret_access_key": "dummy",
        "region_name": "ap-northeast-1",
        "endpoint_url": "http://localstack:4566"
      }
    }'
```
