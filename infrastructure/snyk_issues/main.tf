module "integration" {
  source = "../modules/integration"

  integration_directory = "${path.module}/../../integrations/snyk_issues"
  fleet_integrations    = var.fleet_integrations
}
