resource "aws_s3_bucket" "bucket" {
  bucket              = var.bucket
  bucket_prefix       = var.bucket_prefix
  force_destroy       = var.force_destroy
  object_lock_enabled = var.object_lock_enabled
  tags                = var.tags

  dynamic "server_side_encryption_configuration" {
    for_each = var.kms_key_id != null ? [{
      rule = [{
        apply_server_side_encryption_by_default = [{
          kms_master_key_id = var.kms_key_id
          sse_algorithm     = "aws:kms"
        }]
        bucket_key_enabled = false
      }]
      }] : var.create_kms_key ? [{
      rule = [{
        apply_server_side_encryption_by_default = [{
          kms_master_key_id = aws_kms_key.s3[0].key_id
          sse_algorithm     = "aws:kms"
        }]
        bucket_key_enabled = false
      }]
    }] : var.server_side_encryption_configuration
    content {
      rule {
        apply_server_side_encryption_by_default {
          kms_master_key_id = server_side_encryption_configuration.value.rule[0].apply_server_side_encryption_by_default[0].kms_master_key_id
          sse_algorithm     = server_side_encryption_configuration.value.rule[0].apply_server_side_encryption_by_default[0].sse_algorithm
        }
        bucket_key_enabled = server_side_encryption_configuration.value.rule[0].bucket_key_enabled
      }
    }
  }

  dynamic "versioning" {
    for_each = var.versioning
    content {
      enabled    = versioning.value.enabled
      mfa_delete = versioning.value.mfa_delete
    }
  }

  dynamic "logging" {
    for_each = var.logging
    content {
      target_bucket = logging.value.target_bucket
      target_prefix = logging.value.target_prefix
    }
  }

  dynamic "lifecycle_rule" {
    for_each = var.lifecycle_rule
    content {
      id                                     = lifecycle_rule.value.id
      prefix                                 = lifecycle_rule.value.prefix
      tags                                   = lifecycle_rule.value.tags
      enabled                                = lifecycle_rule.value.enabled
      abort_incomplete_multipart_upload_days = lifecycle_rule.value.abort_incomplete_multipart_upload_days

      dynamic "expiration" {
        for_each = lifecycle_rule.value.expiration
        content {
          date                         = expiration.value.date
          days                         = expiration.value.days
          expired_object_delete_marker = expiration.value.expired_object_delete_marker
        }
      }

      dynamic "transition" {
        for_each = lifecycle_rule.value.transition
        content {
          date          = transition.value.date
          days          = transition.value.days
          storage_class = transition.value.storage_class
        }
      }

      dynamic "noncurrent_version_expiration" {
        for_each = lifecycle_rule.value.noncurrent_version_expiration
        content {
          days = noncurrent_version_expiration.value.days
        }
      }

      dynamic "noncurrent_version_transition" {
        for_each = lifecycle_rule.value.noncurrent_version_transition
        content {
          days          = noncurrent_version_transition.value.days
          storage_class = noncurrent_version_transition.value.storage_class
        }
      }
    }
  }

  dynamic "timeouts" {
    for_each = length(var.timeouts) > 0 ? [var.timeouts] : []
    content {
      create = timeouts.value.create
      read   = timeouts.value.read
      update = timeouts.value.update
      delete = timeouts.value.delete
    }
  }
}

resource "aws_s3_bucket_public_access_block" "public_access_block" {
  bucket                  = aws_s3_bucket.bucket.id
  block_public_acls       = var.public_access_block.block_public_acls
  block_public_policy     = var.public_access_block.block_public_policy
  ignore_public_acls      = var.public_access_block.ignore_public_acls
  restrict_public_buckets = var.public_access_block.restrict_public_buckets
}

resource "aws_s3_bucket_notification" "bucket_notification" {
  count  = length(var.event_notifications) > 0 ? 1 : 0
  bucket = aws_s3_bucket.bucket.id

  dynamic "topic" {
    for_each = flatten([
      for notification in var.event_notifications : [
        for topic_config in notification.topic : merge(notification, { topic_arn = topic_config.topic_arn })
      ]
    ])
    content {
      id            = topic.value.id
      topic_arn     = topic.value.topic_arn
      events        = topic.value.events
      filter_prefix = topic.value.filter_prefix
      filter_suffix = topic.value.filter_suffix
    }
  }

  dynamic "queue" {
    for_each = flatten([
      for notification in var.event_notifications : [
        for queue_config in notification.queue : merge(notification, { queue_arn = queue_config.queue_arn })
      ]
    ])
    content {
      id            = queue.value.id
      queue_arn     = queue.value.queue_arn
      events        = queue.value.events
      filter_prefix = queue.value.filter_prefix
      filter_suffix = queue.value.filter_suffix
    }
  }

  dynamic "lambda_function" {
    for_each = flatten([
      for notification in var.event_notifications : [
        for lambda_config in notification.lambda_function : merge(notification, { lambda_function_arn = lambda_config.lambda_function_arn })
      ]
    ])
    content {
      id                  = lambda_function.value.id
      lambda_function_arn = lambda_function.value.lambda_function_arn
      events              = lambda_function.value.events
      filter_prefix       = lambda_function.value.filter_prefix
      filter_suffix       = lambda_function.value.filter_suffix
    }
  }
}

resource "aws_s3_bucket_replication_configuration" "replication" {
  count  = length(var.replication_configuration) > 0 ? 1 : 0
  bucket = aws_s3_bucket.bucket.id
  role   = var.replication_configuration[0].role

  dynamic "rule" {
    for_each = var.replication_configuration[0].rules
    content {
      id       = rule.value.id
      status   = rule.value.status
      priority = rule.value.priority

      dynamic "delete_marker_replication" {
        for_each = rule.value.delete_marker_replication_status != null ? [rule.value.delete_marker_replication_status] : []
        content {
          status = delete_marker_replication.value
        }
      }

      dynamic "filter" {
        for_each = rule.value.filter != null ? [rule.value.filter] : []
        content {
          prefix = filter.value.prefix
          dynamic "and" {
            for_each = filter.value.tags != null ? [filter.value.tags] : []
            content {
              tags = and.value
            }
          }
        }
      }

      destination {
        bucket        = rule.value.destination.bucket
        storage_class = rule.value.destination.storage_class

        dynamic "encryption_configuration" {
          for_each = rule.value.destination.encryption_configuration != null ? [rule.value.destination.encryption_configuration] : []
          content {
            replica_kms_key_id = encryption_configuration.value.replica_kms_key_id
          }
        }

        dynamic "access_control_translation" {
          for_each = rule.value.destination.access_control_translation != null ? [rule.value.destination.access_control_translation] : []
          content {
            owner = access_control_translation.value.owner
          }
        }

        account = rule.value.destination.account
      }
    }
  }
}
