output "project_name" {
  value = terraform_data.lab.output.project
}

output "environment" {
  value = terraform_data.lab.output.environment
}

output "owner" {
  value = terraform_data.lab.output.owner
}

output "resource_id" {
  value = terraform_data.lab.id
}
