check "encryption_check" {
  assert {
    condition     = length(aws_s3_bucket.bucket.server_side_encryption_configuration) > 0
    error_message = "[SECURITY] Unencrypted S3 buckets can result in data breaches. Enable server-side encryption (e.g., CVE-2017-5638)"
  }
}

check "kms_rotation_check" {
  assert {
    condition     = var.create_kms_key && var.kms_key_id == null ? aws_kms_key.s3[0].enable_key_rotation : true
    error_message = "[INFO] KMS key rotation should be enabled for better security practices"
  }
}

check "kms_policy_check" {
  assert {
    condition     = var.create_kms_key && var.kms_key_id == null ? aws_kms_key.s3[0].policy != null : true
    error_message = "[MEDIUM] KMS key policy should be explicitly defined for access control"
  }
}

check "versioning_check" {
  assert {
    condition     = length(aws_s3_bucket.bucket.versioning) > 0 && aws_s3_bucket.bucket.versioning[0].enabled
    error_message = "[LOW] S3 bucket versioning should be enabled for data protection"
  }
}

check "event_notifications_check" {
  assert {
    condition     = length(var.event_notifications) > 0
    error_message = "[LOW] S3 bucket should have event notifications enabled"
  }
}

check "replication_check" {
  assert {
    condition     = length(var.replication_configuration) > 0
    error_message = "[LOW] S3 bucket should have cross-region replication enabled"
  }
}
