project_name = "cloudnotes"
environment  = "prod"
aws_region   = "us-east-1"

vpc_cidr             = "10.1.0.0/16"
public_subnet_cidrs  = ["10.1.1.0/24", "10.1.2.0/24"]
private_subnet_cidrs = ["10.1.11.0/24", "10.1.12.0/24"]
availability_zones   = ["us-east-1a", "us-east-1b"]

# t3.small provides more headroom for prod workloads
instance_type = "t3.small"

# Replace with your actual office or VPN CIDR before applying
ssh_allowed_cidrs = ["YOUR_IP/32"]
