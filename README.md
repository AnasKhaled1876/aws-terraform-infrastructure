# AWS Infrastructure as Code with Terraform

A portfolio project demonstrating production-style AWS infrastructure using Terraform modules and environment separation.

---

## Architecture

```text
aws-terraform-infrastructure/
├── modules/
│   ├── vpc/            # VPC, subnets, IGW, route tables
│   ├── security-group/ # Inbound/outbound rules
│   ├── ec2/            # Compute instances
│   └── s3/             # Object storage buckets
├── environments/
│   ├── dev/            # Dev: small instances, relaxed rules
│   └── prod/           # Prod: hardened config, separate state
├── provider.tf
└── versions.tf
```

---

## AWS Services

| Service         | Purpose                                    |
|-----------------|--------------------------------------------|
| VPC             | Isolated network with pub/priv subnets     |
| EC2             | Application compute                        |
| S3              | Storage, logs, and Terraform state         |
| Security Groups | Firewall rules for EC2                     |
| IAM             | Least-privilege access for Terraform       |

---

## Remote State

Each environment stores its Terraform state in a separate S3 key to prevent collisions.

```hcl
terraform {
  backend "s3" {
    bucket = "cloudnotes-terraform-state"
    key    = "dev/terraform.tfstate"   # prod uses "prod/terraform.tfstate"
    region = "us-east-1"
  }
}
```

> **Before you begin:** create the S3 bucket manually or via a bootstrap script — Terraform cannot create its own backend bucket.

---

## Prerequisites

- [Terraform](https://developer.hashicorp.com/terraform/install) >= 1.5
- [AWS CLI](https://docs.aws.amazon.com/cli/latest/userguide/install-cliv2.html) configured (`aws configure`)
- IAM user/role with EC2, VPC, S3, and IAM read permissions
- An S3 bucket for remote state (see above)

---

## Usage

```bash
# Clone
git clone https://github.com/AnasKhaled1876/aws-terraform-infrastructure.git
cd aws-terraform-infrastructure

# Deploy dev
cd environments/dev
terraform init
terraform plan
terraform apply

# Tear down when done
terraform destroy
```

Repeat from `environments/prod` for production.

---

## Key Variables (`terraform.tfvars`)

```hcl
project_name         = "cloudnotes"
environment          = "dev"
aws_region           = "us-east-1"
vpc_cidr             = "10.0.0.0/16"
public_subnet_cidrs  = ["10.0.1.0/24", "10.0.2.0/24"]
private_subnet_cidrs = ["10.0.11.0/24", "10.0.12.0/24"]
instance_type        = "t3.micro"
```

---

## Security Practices

- Security groups limit traffic to HTTP/HTTPS/SSH only
- Public and private subnets isolate workloads
- State stored remotely; never committed to Git
- No secrets hardcoded — use env vars or AWS Secrets Manager

---

## Skills Demonstrated

Terraform · AWS Networking · Modular IaC · Remote State · Environment Separation · DevOps Practices

---

## Author

**Anas Khaled** — [github.com/AnasKhaled1876](https://github.com/AnasKhaled1876)
