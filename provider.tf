# AWS provider — region and default tags are injected by each environment
provider "aws" {
  region = var.aws_region

  # Every resource inherits these tags automatically
  default_tags {
    tags = {
      Project     = var.project_name
      Environment = var.environment
      ManagedBy   = "Terraform"
    }
  }
}

# Root-level variables consumed by the provider block
variable "aws_region" {
  description = "AWS region to deploy into"
  type        = string
}

variable "project_name" {
  description = "Short name used across all resource tags and names"
  type        = string
}

variable "environment" {
  description = "Deployment environment (dev | prod)"
  type        = string
}
