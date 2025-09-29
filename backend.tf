# Terraform Backend Configuration
# This file defines the backend configuration for storing Terraform state

terraform {
  # Specify the required Terraform version
  required_version = ">= 1.0"

  # Required providers
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }
}

# AWS Provider configuration
provider "aws" {
  region = var.aws_region
  profile = var.aws_profile
  
  # Optional: Use default tags for all resources
  default_tags {
    tags = {
      Environment   = var.environment
      Project       = var.project_name
      ManagedBy     = "Terraform"
      
    }
  }
}

