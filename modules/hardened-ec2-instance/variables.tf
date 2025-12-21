variable "ami" {
  description = "The AMI to use for the instance (default: n/a)"
  type        = string
}

variable "associate_public_ip_address" {
  description = "Whether to associate a public IP address with an instance in a VPC (default: null)"
  type        = bool
  default     = null
}

variable "availability_zone" {
  description = "The availability zone to launch the instance in (default: null)"
  type        = string
  default     = null
}

variable "credit_specification" {
  description = "Credit specification for burstable instances (default: {})"
  type = object({
    cpu_credits = optional(string, "standard")
  })
  default = {}
}

variable "disable_api_stop" {
  description = "Whether to disable API stop for the instance (default: false)"
  type        = bool
  default     = false
}

variable "disable_api_termination" {
  description = "Whether to enable API termination protection (default: false)"
  type        = bool
  default     = false
}

variable "ebs_block_device" {
  description = "Additional EBS block devices to attach to the instance (default: [])"
  type = list(object({
    device_name           = string
    volume_size           = number
    volume_type           = optional(string, "gp2")
    delete_on_termination = optional(bool, true)
    encrypted             = optional(bool, true)
    iops                  = optional(number)
    snapshot_id           = optional(string)
    throughput            = optional(number)
  }))
  default = []
}

variable "ebs_optimized" {
  description = "Whether the instance is EBS optimized (default: true)"
  type        = bool
  default     = true
}

variable "enable_primary_ipv6" {
  description = "Whether to assign an IPv6 address to the instance (default: null)"
  type        = bool
  default     = null
}

variable "enclave_options" {
  description = "Enclave options for the instance (default: {})"
  type = object({
    enabled = optional(bool, false)
  })
  default = {}
}

variable "ephemeral_block_device" {
  description = "Ephemeral block device configurations (default: [])"
  type = list(object({
    device_name  = string
    virtual_name = optional(string)
    no_device    = optional(bool)
  }))
  default = []
}

variable "get_password_data" {
  description = "Whether to retrieve password data for Windows instances (default: false)"
  type        = bool
  default     = false
}

variable "hibernation" {
  description = "Whether to enable hibernation (default: false)"
  type        = bool
  default     = false
}

variable "host_id" {
  description = "The ID of the dedicated host to launch the instance on (default: null)"
  type        = string
  default     = null
}

variable "iam_instance_profile" {
  description = "The IAM Instance Profile to launch the instance with (default: null)"
  type        = string
  default     = null
}

variable "instance_initiated_shutdown_behavior" {
  description = "Shutdown behavior for the instance (default: null)"
  type        = string
  default     = null
}

variable "instance_type" {
  description = "The type of instance to start (default: \"t2.micro\")"
  type        = string
  default     = "t2.micro"
}

variable "ipv6_address_count" {
  description = "The number of IPv6 addresses to assign to the instance (default: null)"
  type        = number
  default     = null
}

variable "ipv6_addresses" {
  description = "A list of IPv6 addresses to assign to the instance (default: [])"
  type        = list(string)
  default     = []
}

variable "key_name" {
  description = "Key name of the Key Pair to use for the instance (default: null)"
  type        = string
  default     = null
}

variable "maintenance_options" {
  description = "Maintenance options for the instance (default: {})"
  type = object({
    auto_recovery = optional(string, "default")
  })
  default = {}
}

variable "metadata_http_endpoint" {
  description = "Whether the metadata service is available (default: \"enabled\")"
  type        = string
  default     = "enabled"
}

variable "metadata_http_put_response_hop_limit" {
  description = "The desired HTTP PUT response hop limit for instance metadata requests (default: 1)"
  type        = number
  default     = 1
}

variable "metadata_http_tokens" {
  description = "The state of token usage for your instance metadata requests (default: \"required\")"
  type        = string
  default     = "required"
  validation {
    condition     = contains(["optional", "required"], var.metadata_http_tokens)
    error_message = "Metadata http_tokens must be either 'optional' or 'required'."
  }
}

variable "metadata_instance_metadata_tags" {
  description = "Whether to allow access to instance tags from the instance metadata service (default: \"disabled\")"
  type        = string
  default     = "disabled"
}

variable "monitoring" {
  description = "If true, the launched EC2 instance will have detailed monitoring enabled (default: false)"
  type        = bool
  default     = false
}

variable "placement_group" {
  description = "The placement group to launch the instance in (default: null)"
  type        = string
  default     = null
}

variable "placement_partition_number" {
  description = "The placement partition number (default: null)"
  type        = number
  default     = null
}

variable "private_ip" {
  description = "The private IP address to assign to the instance (default: null)"
  type        = string
  default     = null
}

variable "root_block_device" {
  description = "Configuration for the root block device (default: {})"
  type = object({
    volume_size           = optional(number)
    volume_type           = optional(string, "gp2")
    delete_on_termination = optional(bool, true)
    encrypted             = optional(bool, true)
    iops                  = optional(number)
    throughput            = optional(number)
    kms_key_id            = optional(string)
  })
  default = {}
}

variable "secondary_private_ips" {
  description = "A list of secondary private IP addresses to assign to the instance (default: [])"
  type        = list(string)
  default     = []
}

variable "source_dest_check" {
  description = "Whether to enable source/destination checking (default: true)"
  type        = bool
  default     = true
}

variable "subnet_id" {
  description = "The VPC Subnet ID to launch in (default: null)"
  type        = string
  default     = null
}

variable "tags" {
  description = "A map of tags to assign to the resource (default: {})"
  type        = map(string)
  default     = {}
}

variable "tenancy" {
  description = "The tenancy of the instance (default: \"default\")"
  type        = string
  default     = "default"
}

variable "timeouts" {
  description = "Timeouts for operations (default: {})"
  type = object({
    create = optional(string)
    update = optional(string)
    delete = optional(string)
  })
  default = {}
}

variable "user_data" {
  description = "The user data to provide when launching the instance (default: null)"
  type        = string
  default     = null
}

variable "user_data_replace_on_change" {
  description = "Whether to replace the instance when user_data changes (default: false)"
  type        = bool
  default     = false
}

variable "vpc_security_group_ids" {
  description = "A list of security group IDs to associate with (default: [])"
  type        = list(string)
  default     = []
}
