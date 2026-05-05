variable "project_name" {
  type = string
}

variable "environment" {
  type = string
}

variable "bucket_suffix" {
  description = "Short suffix to distinguish buckets in the same account (e.g. 'app', 'logs', 'state')"
  type        = string
}

variable "versioning_enabled" {
  description = "Enable S3 versioning — recommended for state buckets"
  type        = bool
  default     = true
}

variable "force_destroy" {
  description = "Allow bucket deletion even when non-empty — enable in dev only"
  type        = bool
  default     = false
}
