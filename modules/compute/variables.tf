variable "name_prefix" {
  description = "Prefix used in resource names."
  type        = string
}

variable "s3_bucket_arn" {
  description = "ARN of the s3 bucket the instance may read"
  type        = string
}

variable "ami_id" {
  description = "AMI ID available in LocalStack"
  type        = string
}

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
}

variable "public_subnet_id" {
  description = "Public subnet ID for the web servers"
  type        = string
}

variable "web_sg_id" {
  description = "Web security group ID"
  type        = string
}

variable "app_instance_count" {
  description = "Number of app servers"
  type        = number
}

variable "app_subnet_ids" {
  description = "Private app subnet IDs."
  type        = list(string)
}

variable "app_sg_id" {
  description = "App security group ID"
  type        = string
}

variable "db_subnet_id" {
  description = "Private DB subnet ID for the database server"
  type        = string
}

variable "db_sg_id" {
  description = "Database security group ID"
  type        = string
}