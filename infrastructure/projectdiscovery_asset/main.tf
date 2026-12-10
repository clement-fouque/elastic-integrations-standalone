module "integration" {
  source = "../modules/integration"

  integration_directory = "${path.module}/../../integrations/projectdiscovery_asset"
  fleet_integrations    = var.fleet_integrations

  connector_secrets = {
    "projectdiscovery_asset-slack" = jsonencode({ webhookUrl = var.projectdiscovery_asset_slack_webhook_url })
  }
  connector_secret_versions = {
    "projectdiscovery_asset-slack" = var.projectdiscovery_asset_slack_webhook_url_version
  }
}
