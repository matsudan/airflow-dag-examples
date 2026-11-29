## SLAs
### Requirements
- The [`slack` Variable](../../variables/slack.json.example) must be set to send notifications to your Slack channel.
  Copy the template, set your webhook URL, and import it.
  `variables/slack.json` is ignored by Git.

```shell
cp variables/slack.json.example variables/slack.json
# edit webhook_url in variables/slack.json
docker compose run --rm -v "$PWD/variables:/opt/airflow/variables:ro" \
  airflow-cli variables import /opt/airflow/variables/slack.json
```
