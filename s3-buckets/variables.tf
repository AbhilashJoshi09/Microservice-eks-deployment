
variable "bucket1_name" {
  description = "Name of the first S3 bucket"
  type        = string
  default     = "microservices-terraform-state-dev-7a2f1b"
}

variable "bucket2_name" {
  description = "Name of the second S3 bucket"
  type        = string
  default     = "microservices-app-artifacts-dev-7a2f1b"
}

variable "environment" {
  description = "Environment tag for the buckets"
  type        = string
  default     = "dev"
}
