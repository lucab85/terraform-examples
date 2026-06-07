# AWS S3 Bucket (secure defaults)

Creates a production-ready S3 bucket with the settings every bucket should have:

- **All public access blocked**
- **Versioning enabled** (recover overwritten/deleted objects)
- **Encryption at rest** — SSE-S3 (AES256) by default, or SSE-KMS if you pass `kms_key_id`

## Usage

```bash
terraform init
terraform apply -var 'bucket_name=my-unique-bucket-name-2026'
```

| Variable | Default | Description |
| --- | --- | --- |
| `region` | `us-east-1` | AWS region |
| `bucket_name` | — (required) | Globally unique bucket name |
| `kms_key_id` | `null` | KMS key for SSE-KMS; omit for AES256 |

S3 bucket names are globally unique — pick something unlikely to collide.

📖 Full walkthrough: [AWS S3 bucket configuration best practices with Terraform](https://www.terraformpilot.com/articles/aws-s3-bucket-configuration-best-practices-with-terraform/)
