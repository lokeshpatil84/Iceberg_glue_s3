variable "project_name" {
  description = "The name of the project"
  type        = string
  default = "iceberg-glue-s3"
}

variable "region" {
    description = "The AWS region to deploy resources"
    type        = string
    default     = "ap-south-1"
}

variable "s3_bucket" {
    description = "The name of the S3 bucket"
    type        = string
}