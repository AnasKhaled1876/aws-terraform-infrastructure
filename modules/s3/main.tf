resource "aws_s3_bucket" "this" {
  # Bucket names must be globally unique — suffix with project + env
  bucket        = "${var.project_name}-${var.environment}-${var.bucket_suffix}"
  force_destroy = var.force_destroy # set true in dev to allow `terraform destroy`

  tags = { Name = "${var.project_name}-${var.environment}-${var.bucket_suffix}" }
}

# Block all public access — buckets should never be public unless explicitly required
resource "aws_s3_bucket_public_access_block" "this" {
  bucket = aws_s3_bucket.this.id

  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}

# Enable versioning so object history is preserved and state files can be recovered
resource "aws_s3_bucket_versioning" "this" {
  bucket = aws_s3_bucket.this.id

  versioning_configuration {
    status = var.versioning_enabled ? "Enabled" : "Suspended"
  }
}

# Encrypt all objects at rest using the default AWS-managed key (SSE-S3)
resource "aws_s3_bucket_server_side_encryption_configuration" "this" {
  bucket = aws_s3_bucket.this.id

  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm = "AES256"
    }
  }
}
