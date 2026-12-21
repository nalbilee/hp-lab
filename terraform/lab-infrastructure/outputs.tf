output "project_name" {
  description = "Infrastructure project name"
  value       = module.lab_resource.project_name
}

output "environment" {
  description = "Deployment environment"
  value       = module.lab_resource.environment
}

output "owner" {
  description = "Infrastructure owner"
  value       = module.lab_resource.owner
}

output "resource_id" {
  description = "Terraform resource ID"
  value       = module.lab_resource.resource_id
}
