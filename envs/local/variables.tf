variable "project_name" {
  description = "Learning project name."
  type        = string
  default     = "terraform-playground"
}

variable "aws_region" {
  description = "AWS region used by LocalStack."
  type        = string
  default     = "ap-northeast-1"
}

variable "aws_access_key_id" {
  description = "Dummy AWS access key for LocalStack."
  type        = string
  default     = "test"
}

variable "aws_secret_access_key" {
  description = "Dummy AWS secret key for LocalStack."
  type        = string
  default     = "test"
  sensitive   = true
}

variable "localstack_endpoint" {
  description = "LocalStack edge endpoint."
  type        = string
  default     = "http://localhost:4566"
}

variable "default_tags" {
  description = "Common tags for learning resources."
  type        = map(string)
  default = {
    managed_by = "terraform"
    purpose    = "learning"
  }
}

variable "cidr_block" {
  description = "The CIDR block for the VPC"
  type        = string
}

variable "name" {
  description = "The name of the VPC"
  type        = string
}
