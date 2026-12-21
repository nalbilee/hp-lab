resource "terraform_data" "lab" {
  input = {
    project     = var.project_name
    environment = var.environment
    owner       = var.owner
  }
}
