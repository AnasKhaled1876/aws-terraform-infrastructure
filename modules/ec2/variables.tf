variable "project_name" {
  type = string
}

variable "environment" {
  type = string
}

variable "instance_type" {
  description = "EC2 instance type (e.g. t3.micro)"
  type        = string
}

variable "subnet_id" {
  description = "Subnet to launch the instance in"
  type        = string
}

variable "security_group_id" {
  description = "Security group to attach to the instance"
  type        = string
}

variable "key_name" {
  description = "Name of an existing EC2 key pair for SSH access; null disables SSH"
  type        = string
  default     = null
}

variable "root_volume_size_gb" {
  description = "Root EBS volume size in GB"
  type        = number
  default     = 20
}

variable "enable_termination_protection" {
  description = "Prevent accidental termination via console or API — enable in prod"
  type        = bool
  default     = false
}
