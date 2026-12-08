variable "bucket_name" {
  description = "Name of the s3 bucket"
  type        = string
}

variable "force_destroy" {
  description = "Allow destroying the bucket even if it contains objects"
  type        = bool
  default     = true
}