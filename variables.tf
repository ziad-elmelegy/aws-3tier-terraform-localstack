variable "aws_region" {
  description = "Region used inside LocalStack"
  type        = string
  default     = "us-east-1"
}

variable "localstack_endpoint" {
  description = "LocalStack edge endpoint"
  type        = string
  default     = "http://localhost:4566"
}

variable "project_name" {
  description = "Short project neme used as resource prefix"
  type        = string
  default     = "ziad-3tier"
}

variable "environment" {
  description = "Deployment environment label"
  type        = string
  default     = "dev"

  validation {
    condition     = contains(["dev", "staging", "prod"], var.environment)
    error_message = "environment must be one of: dev, staging, prod"
  }
}

variable "tags" {
  description = "Extra tags added to every resource"
  type        = map(string)
  default     = {}
}

variable "vpc_cidr" {
  description = "CIDR bolck of the VPC"
  type        = string
  default     = "10.0.0.0/16"

  validation {
    condition     = can(cidrhost(var.vpc_cidr, 0)) && endswith(var.vpc_cidr, "/16")
    error_message = "vpc_cidr must be a valid /16 CIDR block"
  }
}

variable "azs" {
  description = "Availability Zones to spread subnets across"
  type        = list(string)
  default     = ["us-east-1a", "us-east-1b"]

  validation {
    condition     = length(var.azs) >= 2 && length(var.azs) <= 3
    error_message = "Provided 2 or 3 availability zones"
  }
}

variable "enable_nat_gateway" {
  description = "Create a NAT Gateway for the private app subnets"
  type        = bool
  default     = true
}

variable "web_ingress_cidrs" {
  description = "CIDR blocks allowed to reach the web tier on port 80"
  type        = list(string)
  default     = ["0.0.0.0/0"]
}

variable "bucket_name" {
  description = "s3 bucket name"
  type        = string
  default     = "ziad-3tier-dev-artifacts"
}

variable "ami_id" {
  description = "AMI ID known to LocalStack."
  type        = string
  default     = "ami-f6e9164cca5b01346"
}

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
  default     = "t3.micro"
}

variable "app_instance_count" {
  description = "Number of app servers"
  type        = number
  default     = 2
}