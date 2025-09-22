# Terraform Backend Configuration

This repository contains Terraform configuration files for setting up a robust backend infrastructure for storing Terraform state files.

## Overview

The configuration includes:
- **S3 Backend**: AWS S3 bucket for state storage with encryption and versioning
- **DynamoDB**: State locking mechanism to prevent concurrent modifications
- **Security**: Public access blocked, server-side encryption enabled
- **Alternative Backends**: Examples for Azure, GCP, and Terraform Cloud

## Files Structure

```
├── backend.tf                       # Backend block (empty) – uses external backend.hcl
├── backend.hcl.example              # Example external backend config (copy to backend.hcl)
├── backend-resources.tf             # S3 bucket and DynamoDB table resources
├── variables.tf                     # Input variables
├── outputs.tf                       # Output values
├── terraform.tfvars.example         # Example variables file
├── alternative-backends.tf.example  # Alternative backend configurations
└── README.md                        # This file
```

## Quick Start

### 1. Prerequisites

- AWS CLI configured with appropriate credentials
- Terraform >= 1.0 installed
- Appropriate AWS permissions for S3 and DynamoDB

### 2. Setup

1. Clone or copy these files to your project directory
2. Copy the example variables file:
   ```bash
   cp terraform.tfvars.example terraform.tfvars
   ```
3. Edit `terraform.tfvars` with your specific values:
   ```hcl
   aws_region            = "us-west-2"
   environment           = "prod"
   project_name          = "my-project"
   state_bucket_name     = "my-company-terraform-state"
   dynamodb_table_name   = "my-company-terraform-lock"
   ```

### 3. Configure the Backend (bucket/table names are configurable)

Terraform does not allow variables inside the `backend` block. Instead, use an external backend configuration file.

1) Copy and edit the example backend config:

```bash
cp backend.hcl.example backend.hcl
$EDITOR backend.hcl   # set bucket, key, region, and dynamodb_table
```

2) Initialize Terraform with the backend configuration:

```bash
terraform init -backend-config=backend.hcl
```

### 4. Initialize and Deploy Backend Resources

```bash
# Initialize Terraform (first time only)
terraform init

# Plan the deployment
terraform plan

# Apply the configuration
terraform apply
```

### 5. Configure Backend in Other Projects

After creating the backend resources, use the output to configure other Terraform projects:

In your other Terraform projects, declare the same minimal backend block and supply values via a backend config file:

```hcl
terraform {
  backend "s3" {}
}
```

Then initialize with your chosen values:

```bash
terraform init -backend-config=bucket="your-terraform-state-bucket" \
               -backend-config=key="path/to/your/terraform.tfstate" \
               -backend-config=region="us-west-2" \
               -backend-config=encrypt=true \
               -backend-config=dynamodb_table="terraform-state-lock"
```

## Security Best Practices

- ✅ S3 bucket versioning enabled
- ✅ Server-side encryption (AES256)
- ✅ Public access blocked
- ✅ DynamoDB state locking
- ✅ Lifecycle protection on critical resources

## Alternative Backends

See `alternative-backends.tf.example` for configurations using:
- Azure Storage
- Google Cloud Storage
- Terraform Cloud
- Local backend (development only)

## Troubleshooting

### Common Issues

1. **Bucket already exists**: Choose a globally unique bucket name
2. **Access denied**: Ensure AWS credentials have S3 and DynamoDB permissions
3. **State lock**: If locked, check DynamoDB table for stuck locks

### Required AWS Permissions

```json
{
  "Version": "2012-10-17",
  "Statement": [
    {
      "Effect": "Allow",
      "Action": [
        "s3:ListBucket",
        "s3:GetObject",
        "s3:PutObject",
        "s3:DeleteObject"
      ],
      "Resource": [
        "arn:aws:s3:::your-terraform-state-bucket",
        "arn:aws:s3:::your-terraform-state-bucket/*"
      ]
    },
    {
      "Effect": "Allow",
      "Action": [
        "dynamodb:GetItem",
        "dynamodb:PutItem",
        "dynamodb:DeleteItem"
      ],
      "Resource": "arn:aws:dynamodb:*:*:table/terraform-state-lock"
    }
  ]
}
```

## Migration from Local State

If you have existing local state files:

```bash
# Initialize with backend configuration
terraform init

# Terraform will prompt to migrate existing state
# Answer 'yes' when prompted
```

## Cleanup

To destroy the backend resources (⚠️ **WARNING**: This will delete your state storage):

```bash
terraform destroy
```

## Contributing

1. Update variables in `terraform.tfvars`
2. Test changes with `terraform plan`
3. Apply changes with `terraform apply`
4. Update documentation as needed
