data "aws_caller_identity" "current" {}

resource "aws_kms_key" "s3" {
  count                   = var.kms_key_id == null && var.create_kms_key ? 1 : 0
  description             = var.kms_key_description
  deletion_window_in_days = var.kms_key_deletion_window_in_days
  policy = var.kms_key_policy != null ? var.kms_key_policy : jsonencode({
    Version = "2012-10-17"
    Id      = "s3-bucket-encryption-key-policy"
    Statement = [
      {
        Sid    = "Enable IAM User Permissions"
        Effect = "Allow"
        Principal = {
          AWS = "arn:aws:iam::${data.aws_caller_identity.current.account_id}:root"
        }
        Action   = "kms:*"
        Resource = "*"
      },
      {
        Sid    = "Allow S3 to use the key"
        Effect = "Allow"
        Principal = {
          Service = "s3.amazonaws.com"
        }
        Action = [
          "kms:Decrypt",
          "kms:DescribeKey",
          "kms:GenerateDataKey",
          "kms:GenerateDataKey*",
          "kms:ReEncrypt*"
        ]
        Resource = "*"
      }
    ]
  })
  enable_key_rotation = var.enable_key_rotation
}

resource "aws_kms_alias" "s3" {
  count         = var.kms_key_id == null && var.create_kms_key ? 1 : 0
  name          = var.kms_key_alias
  target_key_id = aws_kms_key.s3[0].key_id
}