variable "project_name" {
  type = string
}

variable "environment" {
  type = string
}

variable "vpc_id" {
  description = "VPC to attach the security group to"
  type        = string
}

variable "ssh_allowed_cidrs" {
  description = "CIDR blocks allowed to SSH in — restrict in prod"
  type        = list(string)
  default     = ["0.0.0.0/0"]
}
