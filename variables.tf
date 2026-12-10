variable "project_name" {
  type        = string
  description = "Short prefix for all Azure resources"
  default     = "tfquickstart"
}

variable "environment" {
  type        = string
  description = "Deployment environment"
  default     = "dev"
}

variable "location" {
  type        = string
  description = "Azure region"
  default     = "westeurope"
}