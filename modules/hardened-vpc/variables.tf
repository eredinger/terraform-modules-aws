
variable "assign_generated_ipv6_cidr_block" {
  description = "Whether or not to assign a generated IPv6 CIDR block (default: false)"
  type        = bool
  default     = false
}

variable "cidr_block" {
  description = "The CIDR block for the VPC (default: n/a)"
  type        = string
}

variable "enable_classiclink" {
  description = "Whether or not the VPC has Classiclink enabled (default: false)"
  type        = bool
  default     = false
}

variable "enable_classiclink_dns_support" {
  description = "Whether or not the VPC has Classiclink DNS support (default: false)"
  type        = bool
  default     = false
}

variable "enable_dns_hostnames" {
  description = "Whether or not the VPC has DNS hostname support (default: false)"
  type        = bool
  default     = false
}

variable "enable_dns_support" {
  description = "Whether or not the VPC has DNS support (default: true)"
  type        = bool
  default     = true
}

variable "instance_tenancy" {
  description = "The tenancy options for instances launched into the VPC (default: \"default\")"
  type        = string
  default     = "default"
}

variable "tags" {
  description = "A map of tags to assign to the resource (default: {})"
  type        = map(string)
  default     = {}
}

variable "timeouts" {
  description = "Timeouts for operations (default: {})"
  type = object({
    create = optional(string)
    delete = optional(string)
  })
  default = {}
}
