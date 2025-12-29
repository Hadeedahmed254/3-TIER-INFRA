variable "aws_region" {
  type        = string
  description = "AWS region to create resources in"
}

variable "bucket_name" {
  type        = string
  description = "S3 bucket name (must be globally unique)"
}
