output "arn" {
  description = "The ARN of the bucket"
  value       = aws_s3_bucket.bucket.arn
}

output "bucket" {
  description = "The name of the bucket"
  value       = aws_s3_bucket.bucket.bucket
}

output "bucket_domain_name" {
  description = "The bucket domain name"
  value       = aws_s3_bucket.bucket.bucket_domain_name
}

output "bucket_regional_domain_name" {
  description = "The bucket regional domain name"
  value       = aws_s3_bucket.bucket.bucket_regional_domain_name
}

output "hosted_zone_id" {
  description = "The Route 53 Hosted Zone ID for this bucket's region"
  value       = aws_s3_bucket.bucket.hosted_zone_id
}

output "id" {
  description = "The bucket ID"
  value       = aws_s3_bucket.bucket.id
}

output "region" {
  description = "The AWS region this bucket resides in"
  value       = aws_s3_bucket.bucket.region
}

output "tags_all" {
  description = "A map of tags assigned to the resource"
  value       = aws_s3_bucket.bucket.tags_all
}

output "kms_key_arn" {
  description = "ARN of the created KMS key"
  value       = var.create_kms_key ? aws_kms_key.s3[0].arn : null
}

output "kms_key_id" {
  description = "ID of the created KMS key"
  value       = var.create_kms_key ? aws_kms_key.s3[0].key_id : null
}

output "website_domain" {
  description = "The domain of the website endpoint"
  value       = aws_s3_bucket.bucket.website_domain
}

output "website_endpoint" {
  description = "The website endpoint"
  value       = aws_s3_bucket.bucket.website_endpoint
}

output "versioning_warning" {
  description = "Warning if versioning is not enabled"
  value       = length(aws_s3_bucket.bucket.versioning) == 0 || !aws_s3_bucket.bucket.versioning[0].enabled ? "Warning: S3 bucket versioning is not enabled" : ""
}

