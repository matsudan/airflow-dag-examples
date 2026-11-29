# airflow-dag-examples

This repository contains examples of Airflow DAGs. You can run the examples locally with Docker. See [Running Airflow in Docker](https://airflow.apache.org/docs/apache-airflow/stable/howto/docker-compose/index.html) for a quick-start guide.
The DAG examples are in the `dags` directory.

## Requirements

* Docker

## Setup

### Connections and Variables

After starting Airflow with `docker compose up`, run the following script once.
It adds the `aws_default` Connection and imports the Variables in the `variables` directory.

```shell
bash scripts/init-local.sh
```

### Variables

Airflow Variables are stored as JSON files in the `variables` directory.
`scripts/init-local.sh` imports only `*.json` files.

Files named `*.json.example` are templates for Variables that contain secrets.
Copy the template to `*.json` and set your own values.
Add the copied file to `.gitignore` so that it is not committed (`variables/slack.json` is already ignored).

```shell
cp variables/slack.json.example variables/slack.json
```
