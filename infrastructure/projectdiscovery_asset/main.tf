module "integration" {
  source = "../modules/integration"

  integration_directory = "${path.module}/../../integrations/projectdiscovery_asset"
  fleet_integrations    = var.fleet_integrations

  connector_secrets = {
    "projectdiscovery-asset-slack" = jsonencode({ webhookUrl = var.projectdiscovery_slack_webhook_url })
  }
  connector_secret_versions = {
    "projectdiscovery-asset-slack" = var.projectdiscovery_slack_webhook_url_version
  }
}
