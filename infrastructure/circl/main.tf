module "integration" {
  source = "../modules/integration"

  integration_directory = "${path.module}/../../integrations/circl"
  fleet_integrations    = var.fleet_integrations

  connector_secrets = {
    "circl-slack" = jsonencode({ webhookUrl = var.circl_slack_webhook_url })
  }
  connector_secret_versions = {
    "circl-slack" = var.circl_slack_webhook_url_version
  }
}
