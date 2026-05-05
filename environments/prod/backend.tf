# Remote state for prod — separate key from dev prevents any state collision
terraform {
  backend "s3" {
    bucket = "cloudnotes-terraform-state"
    key    = "prod/terraform.tfstate"
    region = "us-east-1"
  }
}
