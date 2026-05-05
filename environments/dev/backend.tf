# Remote state for dev — isolated from prod by key path
terraform {
  backend "s3" {
    bucket = "cloudnotes-terraform-state"
    key    = "dev/terraform.tfstate"
    region = "us-east-1"
  }
}
