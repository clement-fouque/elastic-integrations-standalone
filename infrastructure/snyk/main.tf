module "integration" {
  source = "../modules/integration"

  integration_directory = "${path.module}/../../integrations/snyk"
  fleet_integrations    = var.fleet_integrations
}
