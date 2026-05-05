output "vpc_id" {
  value = module.vpc.vpc_id
}

output "public_subnet_ids" {
  value = module.vpc.public_subnet_ids
}

output "ec2_public_ip" {
  value = module.ec2.public_ip
}

output "s3_bucket_arn" {
  description = "Use this ARN to grant other services access via IAM policies"
  value       = module.s3.bucket_arn
}
