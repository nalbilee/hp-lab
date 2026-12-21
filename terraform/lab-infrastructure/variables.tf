variable "project_name" {
  description = "Name of the infrastructure project"
  type        = string
  default     = "HP-LAB"
}

variable "environment" {
  description = "Deployment environment"
  type        = string
  default     = "training"
}

variable "owner" {
  description = "Infrastructure owner"
  type        = string
  default     = "sysadmin"
}
