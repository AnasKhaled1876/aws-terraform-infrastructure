variable "project_name" {
  type = string
}

variable "environment" {
  type    = string
  default = "prod"
}

variable "aws_region" {
  type = string
}

variable "vpc_cidr" {
  type = string
}

variable "public_subnet_cidrs" {
  type = list(string)
}

variable "private_subnet_cidrs" {
  type = list(string)
}

variable "availability_zones" {
  type = list(string)
}

variable "instance_type" {
  type = string
}

variable "ssh_allowed_cidrs" {
  description = "Restrict to your office or VPN CIDR — never use 0.0.0.0/0 in prod"
  type        = list(string)
}
