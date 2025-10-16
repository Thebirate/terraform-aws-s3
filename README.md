# Terraform AWS S3 Module

This Terraform module creates an AWS S3 bucket with security best practices including public access blocking, ownership controls, versioning, and encryption.

## Features

- Automatic bucket naming or custom bucket names
- Public access blocking enabled by default
- Bucket ownership controls (BucketOwnerEnforced)
- Optional versioning
- Server-side encryption (AES256 or KMS)
- Configurable tags

## Usage

### Basic S3 Bucket

```hcl
module "s3_bucket" {
  source = "github.com/your_github_username/terraform-aws-s3"

  project_name = "my-app"
  environment  = "production"
  
  # Optional: Enable versioning
  enable_versioning = true
}
```

### S3 Bucket with KMS Encryption

```hcl
module "s3_encrypted_bucket" {
  source = "github.com/your_github_username/terraform-aws-s3"

  project_name = "my-app"
  environment  = "production"
  bucket_name  = "my-custom-bucket-name"
  
  # Enable versioning for compliance
  enable_versioning = true
  
  # Use KMS encryption
  kms_key_id = "arn:aws:kms:us-east-1:123456789012:key/12345678-1234-1234-1234-123456789012"
  
  additional_tags = {
    Compliance = "PCI-DSS"
    DataClass  = "Sensitive"
  }
}
```

### S3 Bucket for Static Website Assets

```hcl
module "static_assets_bucket" {
  source = "github.com/your_github_username/terraform-aws-s3"

  project_name = "my-website"
  environment  = "production"
  bucket_name  = "my-website-assets"
  
  enable_versioning = true
  
  additional_tags = {
    Purpose = "StaticWebsite"
  }
}
```

## Requirements

| Name | Version |
|------|---------|
| terraform | >= 1.0 |
| aws | ~> 5.0 |

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| project_name | The name of the project, used for resource naming | `string` | n/a | yes |
| environment | The deployment environment (e.g., dev, prod) | `string` | n/a | yes |
| bucket_name | The name of the S3 bucket. If not provided, a name will be generated | `string` | `""` | no |
| enable_versioning | Enable versioning for the S3 bucket | `bool` | `false` | no |
| kms_key_id | The ARN of the KMS key to use for encryption. If not provided, uses AES256 (SSE-S3) | `string` | `null` | no |
| additional_tags | Additional tags to apply to the S3 bucket | `map(string)` | `{}` | no |

## Outputs

| Name | Description |
|------|-------------|
| bucket_id | The name of the S3 bucket |
| bucket_arn | The ARN of the S3 bucket |
| bucket_domain_name | The bucket domain name |

## Security Features

This module implements AWS S3 security best practices:

- **Public Access Blocking**: All public access is blocked by default
  - `block_public_acls = true`
  - `block_public_policy = true`
  - `ignore_public_acls = true`
  - `restrict_public_buckets = true`

- **Ownership Controls**: BucketOwnerEnforced for simplified access management

- **Encryption**: Server-side encryption enabled by default
  - AES256 (SSE-S3) by default
  - Optional KMS encryption for enhanced security

- **Versioning**: Optional versioning to protect against accidental deletion

## Notes

- **Bucket Naming**: If no bucket name is provided, the module generates one using the pattern `${project_name}-${environment}-bucket`. Bucket names must be globally unique across all AWS accounts.

- **Versioning**: Once enabled, versioning cannot be fully disabled (only suspended). Consider the cost implications of versioning for buckets with frequent object updates.

- **KMS Encryption**: When using KMS encryption, ensure your KMS key policy allows the necessary S3 service permissions. KMS encryption incurs additional costs compared to SSE-S3.

- **Data Classification**: Use tags to identify data classification levels and ensure appropriate security controls.

## Cost Considerations

- **Storage**: Standard S3 storage pricing applies
- **Versioning**: Costs increase as each version is stored separately
- **KMS**: Additional charges for KMS key usage (~$1/month + $0.03 per 10,000 requests)
- **Data Transfer**: Outbound data transfer charges apply

## Compliance

This module supports various compliance frameworks:
- **PCI-DSS**: With KMS encryption and versioning enabled
- **HIPAA**: Meets HIPAA-eligible configuration requirements
- **SOC 2**: Supports audit logging via CloudTrail (enable separately)
