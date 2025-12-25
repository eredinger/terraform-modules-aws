variable "ami" {
  description = "The AMI to use for the instance"
  type        = string
  validation {
    condition     = var.ami != null && var.ami != "" && can(regex("^ami-[a-f0-9]{8,17}$", var.ami))
    error_message = "AMI must be a valid AWS AMI ID (format: ami-xxxxxxxx or ami-xxxxxxxxxxxxxxxxx)"
  }
}

variable "associate_public_ip_address" {
  description = "Whether to associate a public IP address with an instance in a VPC (default: null)"
  type        = bool
  default     = null
}

variable "availability_zone" {
  description = "The availability zone to launch the instance in"
  type        = string
  validation {
    condition     = var.availability_zone != null && var.availability_zone != ""
    error_message = "Availability zone must be specified"
  }
}

variable "credit_specification" {
  description = "Credit specification for burstable instances"
  type = object({
    cpu_credits = optional(string)
  })
  default = {
    cpu_credits = "standard"
  }
}

variable "disable_api_stop" {
  description = "Whether to disable API stop for the instance (default: true)"
  type        = bool
  default     = true
}

variable "disable_api_termination" {
  description = "Whether to enable API termination protection. We recommend enabling this, but the default is false because it prevents Terraform applies from deleting the instance (default: false)."
  type        = bool
  default     = false
}

variable "ebs_block_device" {
  description = "Additional EBS block devices to attach to the instance (default: [])"
  type = list(object({
    device_name           = string
    volume_size           = number
    volume_type           = optional(string)
    delete_on_termination = optional(bool)
    encrypted             = optional(bool)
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
  description = "Enclave options for the instance"
  type = object({
    enabled = optional(bool)
  })
  default = {
    enabled = false
  }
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
  description = "Shutdown behavior for the instance (default: \"stop\")"
  type        = string
  default     = "stop"
}

variable "instance_name" {
  description = "The name tag for the instance (default: null)"
  type        = string
  default     = null
}

variable "instance_type" {
  description = "The type of instance to start"
  type        = string
  validation {
    condition     = var.instance_type != null && var.instance_type != ""
    error_message = "Instance type must be specified"
  }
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
  description = "Maintenance options for the instance"
  type = object({
    auto_recovery = optional(string)
  })
  default = {
    auto_recovery = "default"
  }
}

variable "metadata_options" {
  description = "Metadata service options."
  type = object({
    http_endpoint               = optional(string)
    http_put_response_hop_limit = optional(number)
    instance_metadata_tags      = optional(string)
  })
  default = {
    http_endpoint               = "disabled"
    http_put_response_hop_limit = 1
    instance_metadata_tags      = "disabled"
  }
}

variable "monitoring" {
  description = "If true, the launched EC2 instance will have detailed monitoring enabled (default: false)."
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
  description = "Configuration for the root block device"
  type = object({
    volume_size           = optional(number)
    volume_type           = optional(string)
    delete_on_termination = optional(bool)
    encrypted             = optional(bool)
    iops                  = optional(number)
    throughput            = optional(number)
    kms_key_id            = optional(string)
  })
  default = {
    volume_type           = "gp3"
    delete_on_termination = true
    encrypted             = true
  }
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
  description = "The VPC Subnet ID to launch in"
  type        = string
  validation {
    condition     = var.subnet_id != null && var.subnet_id != "" && can(regex("^subnet-[a-f0-9]{8,17}$", var.subnet_id))
    error_message = "Subnet ID must be a valid AWS subnet ID (format: subnet-xxxxxxxx or subnet-xxxxxxxxxxxxxxxxx)"
  }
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
  description = "Timeouts for operations"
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

variable "vpc_id" {
  description = "The VPC ID where the security group will be created (default: null). Required if creating a security group."
  type        = string
  default     = null
  validation {
    condition     = var.vpc_id == null || (var.vpc_id != "" && can(regex("^vpc-[a-f0-9]{8,17}$", var.vpc_id)))
    error_message = "VPC ID must be a valid AWS VPC ID (format: vpc-xxxxxxxx or vpc-xxxxxxxxxxxxxxxxx) if specified"
  }
}

variable "security_group_name" {
  description = "The name of the security group"
  type        = string
  validation {
    condition     = var.vpc_id == null || (var.security_group_name != null && var.security_group_name != "" && length(var.security_group_name) <= 255 && can(regex("^[a-zA-Z0-9 ._-:/()#,@\\[\\]+=&;{}!$*]*$", var.security_group_name)))
    error_message = "Security group name must be 1-255 characters and contain only alphanumeric characters and symbols ._-:/()#,@[]+=&;{}!$* when creating a security group"
  }
}

variable "security_group_description" {
  description = "The description of the security group (default: 'Security group for hardened EC2 instance')"
  type        = string
  default     = "Security group for hardened EC2 instance"
}

variable "ingress_rules" {
  description = "List of ingress rules for the security group (default: []). At least one ingress or egress rule should be defined to avoid complete lockdown."
  type = list(object({
    from_port   = number
    to_port     = number
    protocol    = string
    cidr_blocks = optional(list(string), [])
    description = optional(string, "")
  }))
  default = []
  validation {
    condition = alltrue(flatten([
      for rule in var.ingress_rules : [
        rule.from_port >= -1 && rule.from_port <= 65535,
        rule.to_port >= -1 && rule.to_port <= 65535,
        rule.from_port <= rule.to_port,
        contains(["-1", "tcp", "udp", "icmp"], rule.protocol) || can(regex("^[0-9]+$", rule.protocol)),
        length(rule.description) <= 255,
        alltrue([for cidr in coalesce(rule.cidr_blocks, []) : can(regex("^([0-9]{1,3}\\.){3}[0-9]{1,3}(\\/([0-9]|[1-2][0-9]|3[0-2]))?$", cidr))])
      ]
    ]))
    error_message = "Ingress rules must have valid ports (0-65535, from_port <= to_port), protocol (-1, tcp, udp, icmp, or number), description <= 255 chars, and valid CIDR blocks."
  }
}

variable "egress_rules" {
  description = "List of egress rules for the security group (default: []). At least one ingress or egress rule should be defined to avoid complete lockdown."
  type = list(object({
    from_port   = number
    to_port     = number
    protocol    = string
    cidr_blocks = optional(list(string), [])
    description = optional(string, "")
  }))
  default = []
  validation {
    condition = alltrue(flatten([
      for rule in var.egress_rules : [
        rule.from_port >= -1 && rule.from_port <= 65535,
        rule.to_port >= -1 && rule.to_port <= 65535,
        rule.from_port <= rule.to_port,
        contains(["-1", "tcp", "udp", "icmp"], rule.protocol) || can(regex("^[0-9]+$", rule.protocol)),
        length(rule.description) <= 255,
        alltrue([for cidr in coalesce(rule.cidr_blocks, []) : can(regex("^([0-9]{1,3}\\.){3}[0-9]{1,3}(\\/([0-9]|[1-2][0-9]|3[0-2]))?$", cidr))])
      ]
    ]))
    error_message = "Egress rules must have valid ports (0-65535, from_port <= to_port), protocol (-1, tcp, udp, icmp, or number), description <= 255 chars, and valid CIDR blocks."
  }
}

variable "vpc_security_group_ids" {
  description = "A list of security group IDs to associate with (default: [])"
  type        = list(string)
  default     = []
  validation {
    condition = alltrue([
      for id in var.vpc_security_group_ids : can(regex("^sg-[a-f0-9]{8,17}$", id))
    ])
    error_message = "Each security group ID must be a valid AWS security group ID (format: sg-xxxxxxxx or sg-xxxxxxxxxxxxxxxxx)"
  }
}

variable "use_customer_managed_kms" {
  description = "Whether to use a customer-managed KMS key for volume encryption (default: false). If false, uses AWS managed key."
  type        = bool
  default     = false
}

variable "enable_ssm" {
  description = "Whether to enable AWS Systems Manager (SSM) for the instance (default: false)"
  type        = bool
  default     = false
}

variable "ssm_role_name" {
  description = "Name for the SSM IAM role (default: auto-generated)"
  type        = string
  default     = null
}

variable "ssm_instance_profile_name" {
  description = "Name for the SSM instance profile (default: auto-generated)"
  type        = string
  default     = null
}

variable "kms_key_alias" {
  description = "Alias for the KMS key (default: auto-generated)"
  type        = string
  default     = null
}

variable "ssm_kms_policy_name" {
  description = "Name for the SSM KMS policy (default: auto-generated)"
  type        = string
  default     = null
}
