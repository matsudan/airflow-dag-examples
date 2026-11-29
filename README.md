# airflow-dag-examples

This repository has some examples of Airflow DAGs. You can run the DAG examples on your local docker. The guide to quickly start Airflow in Docker can be found [here](https://airflow.apache.org/docs/apache-airflow/stable/howto/docker-compose/index.html).
The DAG examples can be found in the `dags` directory.

## Requirements

* docker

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
