# 3-Tier AWS Infrastructure with Terraform & LocalStack

Modular Terraform architecture deploying a 3-tier web application stack (Web, App, Database) on AWS emulated via LocalStack.

## Architecture Overview
- **Network (`modules/network`)**: Custom VPC (`10.0.0.0/16`), Multi-AZ Public, Private App, and Private DB subnets, Internet Gateway, and optional NAT Gateway.
- **Security (`modules/security`)**: Chained Security Groups enforcing least-privilege traffic flow (`Internet -> Web:80 -> App:80 -> DB:3306`).
- **Storage (`modules/storage`)**: Private S3 bucket with versioning, AES256 server-side encryption, and public access blocks enabled.
- **Compute (`modules/compute`)**:
  - **Web Tier**: EC2 instance in public subnet running Nginx with IMDSv2 enforced.
  - **App Tier**: Round-robin EC2 instances across private app subnets (`count.index % length(subnets)`) with IAM read-only S3 instance profile.
  - **DB Tier**: MySQL EC2 instance isolated in private DB subnet without internet egress or S3 permissions.

## Usage
```bash
terraform init
terraform validate
terraform plan
terraform apply