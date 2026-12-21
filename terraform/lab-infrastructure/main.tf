terraform {
  required_version = ">= 1.0"
}

module "lab_resource" {
  source = "./modules/lab-resource"

  project_name = var.project_name
  environment  = var.environment
  owner        = var.owner
}
