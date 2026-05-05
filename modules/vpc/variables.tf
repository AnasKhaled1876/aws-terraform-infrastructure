variable "project_name" {
  description = "Short name used in resource tags and names"
  type        = string
}

variable "environment" {
  description = "dev | prod"
  type        = string
}

variable "vpc_cidr" {
  description = "CIDR block for the VPC (e.g. 10.0.0.0/16)"
  type        = string
}

variable "public_subnet_cidrs" {
  description = "List of CIDR blocks for public subnets — one per AZ"
  type        = list(string)
}

variable "private_subnet_cidrs" {
  description = "List of CIDR blocks for private subnets — one per AZ"
  type        = list(string)
}

variable "availability_zones" {
  description = "List of AZs to spread subnets across"
  type        = list(string)
}
