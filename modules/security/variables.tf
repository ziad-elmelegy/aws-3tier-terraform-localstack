variable "name_prefix" {
  description = "Prefix used in resource names."
  type        = string
}

variable "vpc_id" {
  description = "ID of the VPC."
  type        = string
}

variable "web_ingress_cidrs" {
  description = "CIDR blocks allowed to reach the web tier on port 80"
  type        = list(string)
}