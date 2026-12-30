module "integration" {
  source = "../modules/integration"

  integration_directory = "${path.module}/../../integrations/circl_kev"
  fleet_integrations    = var.fleet_integrations

  connector_secrets = {
    "circl-kev-slack" = jsonencode({ webhookUrl = var.circl_kev_slack_webhook_url })
  }
  connector_secret_versions = {
    "circl-kev-slack" = var.circl_kev_slack_webhook_url_version
  }
}
