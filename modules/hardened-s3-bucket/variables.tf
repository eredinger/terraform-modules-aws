variable "bucket" {
  description = "The name of the bucket (conflicts with bucket_prefix) (default: null)"
  type        = string
  default     = null
}

variable "bucket_prefix" {
  description = "Creates a unique bucket name beginning with the specified prefix (conflicts with bucket) (default: null)"
  type        = string
  default     = null
}

variable "force_destroy" {
  description = "Whether to allow destruction of the bucket even if it contains objects (default: false)"
  type        = bool
  default     = false
}

variable "object_lock_enabled" {
  description = "Whether S3 Object Lock is enabled for the bucket (default: false)"
  type        = bool
  default     = false
}

variable "tags" {
  description = "A map of tags to assign to the bucket (default: {})"
  type        = map(string)
  default     = {}
}

variable "server_side_encryption_configuration" {
  description = "The server-side encryption configuration (default: AES256 encryption)"
  type = list(object({
    rule = list(object({
      apply_server_side_encryption_by_default = optional(list(object({
        kms_master_key_id = optional(string)
        sse_algorithm     = string
      })), [])
      bucket_key_enabled = optional(bool)
    }))
  }))
  default = [{
    rule = [{
      apply_server_side_encryption_by_default = [{
        sse_algorithm = "aws:kms"
      }]
      bucket_key_enabled = false
    }]
  }]
}

variable "versioning" {
  description = "The versioning configuration (default: enabled)"
  type = list(object({
    enabled    = optional(bool)
    mfa_delete = optional(bool)
  }))
  default = [{
    enabled = true
  }]
}

variable "logging" {
  description = "The logging configuration (default: [])"
  type = list(object({
    target_bucket = string
    target_prefix = optional(string)
  }))
  default = []
}

variable "lifecycle_rule" {
  description = "The lifecycle configuration (default: [])"
  type = list(object({
    id                                     = optional(string)
    prefix                                 = optional(string)
    tags                                   = optional(map(string))
    enabled                                = bool
    abort_incomplete_multipart_upload_days = optional(number)
    expiration = optional(list(object({
      date                         = optional(string)
      days                         = optional(number)
      expired_object_delete_marker = optional(bool)
    })), [])
    transition = optional(list(object({
      date          = optional(string)
      days          = optional(number)
      storage_class = string
    })), [])
    noncurrent_version_expiration = optional(list(object({
      days = number
    })), [])
    noncurrent_version_transition = optional(list(object({
      days          = number
      storage_class = string
    })), [])
  }))
  default = []
}

variable "public_access_block" {
  description = "Public access block configuration (default: all blocks enabled)"
  type = object({
    block_public_acls       = optional(bool, true)
    block_public_policy     = optional(bool, true)
    ignore_public_acls      = optional(bool, true)
    restrict_public_buckets = optional(bool, true)
  })
  default = {}
}

variable "create_kms_key" {
  description = "Whether to create a KMS key for S3 bucket encryption (default: true)"
  type        = bool
  default     = true
}

variable "kms_key_id" {
  description = "ID or ARN of an existing KMS key to use for S3 bucket encryption (default: null)"
  type        = string
  default     = null
}

variable "kms_key_description" {
  description = "Description of the KMS key (default: \"KMS key for S3 bucket encryption\")"
  type        = string
  default     = "KMS key for S3 bucket encryption"
}

variable "kms_key_deletion_window_in_days" {
  description = "Duration in days after which the key is deleted after destruction (default: 30)"
  type        = number
  default     = 30
}

variable "kms_key_policy" {
  description = "A valid policy JSON document for the KMS key (default: allows S3 service and account root)"
  type        = string
  default     = null
}

variable "enable_key_rotation" {
  description = "Whether to enable key rotation (default: true)"
  type        = bool
  default     = true
}

variable "kms_key_alias" {
  description = "Alias for the KMS key (default: alias/s3-bucket-key)"
  type        = string
  default     = "alias/s3-bucket-key"
}

variable "event_notifications" {
  description = "Event notifications configuration (default: [])"
  type = list(object({
    id            = optional(string)
    events        = list(string)
    filter_prefix = optional(string)
    filter_suffix = optional(string)
    topic = optional(list(object({
      topic_arn = string
    })), [])
    queue = optional(list(object({
      queue_arn = string
    })), [])
    lambda_function = optional(list(object({
      lambda_function_arn = string
    })), [])
  }))
  default = []
}

variable "replication_configuration" {
  description = "Replication configuration (default: [])"
  type = list(object({
    role = string
    rules = list(object({
      id                               = optional(string)
      status                           = string
      priority                         = optional(number)
      delete_marker_replication_status = optional(string)
      filter = optional(object({
        prefix = optional(string)
        tags   = optional(map(string))
      }))
      destination = object({
        bucket        = string
        storage_class = optional(string)
        encryption_configuration = optional(object({
          replica_kms_key_id = string
        }))
        access_control_translation = optional(object({
          owner = string
        }))
        account = optional(string)
      })
    }))
  }))
  default = []
}

variable "timeouts" {
  description = "Timeouts for operations (default: {})"
  type = object({
    create = optional(string)
    read   = optional(string)
    update = optional(string)
    delete = optional(string)
  })
  default = {}
}
