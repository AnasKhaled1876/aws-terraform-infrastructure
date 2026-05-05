output "vpc_id" {
  value = module.vpc.vpc_id
}

output "public_subnet_ids" {
  value = module.vpc.public_subnet_ids
}

output "ec2_public_ip" {
  description = "SSH to this IP to reach the dev instance"
  value       = module.ec2.public_ip
}

output "s3_bucket_id" {
  value = module.s3.bucket_id
}
