# Variables for Terraform Backend Configuration

variable "aws_region" {
  description = "AWS region for resources"
  type        = string
  default     = "us-west-2"
}

variable "environment" {
  description = "Environment name (dev, staging, prod)"
  type        = string
  default     = "dev"
}

variable "project_name" {
  description = "Name of the project"
  type        = string
  default     = "terraform-backend"
}

variable "state_bucket_name" {
  description = "Name of the S3 bucket for Terraform state"
  type        = string
  default     = "robterraformstate"
}

variable "dynamodb_table_name" {
  description = "Name of the DynamoDB table for state locking"
  type        = string
  default     = "robterraform-state-lock"
}

# AWS CLI profile name to use for authentication with the AWS provider.
# Set to "default" to use the default AWS CLI profile, or override in terraform.tfvars.
variable "aws_profile" {
  description = "AWS CLI profile name"
  type        = string
  default     = "512752756525_AdministratorAccess"
}
