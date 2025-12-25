resource "aws_instance" "instance" {
  # checkov:skip=CKV_AWS_79:IMDS is disabled by default or enforced to IMDSv2 when enabled
  ami                                  = var.ami
  instance_type                        = var.instance_type
  availability_zone                    = var.availability_zone
  key_name                             = local.key_name
  vpc_security_group_ids               = concat(var.vpc_security_group_ids, [for sg in aws_security_group.instance : sg.id])
  subnet_id                            = var.subnet_id
  associate_public_ip_address          = var.associate_public_ip_address
  private_ip                           = var.private_ip
  secondary_private_ips                = var.secondary_private_ips
  tags                                 = merge(var.tags, { Name = local.instance_name })
  user_data                            = var.user_data
  user_data_replace_on_change          = var.user_data_replace_on_change
  tenancy                              = var.tenancy
  iam_instance_profile                 = var.enable_ssm ? aws_iam_instance_profile.ssm[0].name : var.iam_instance_profile
  monitoring                           = var.monitoring
  ebs_optimized                        = var.ebs_optimized
  disable_api_termination              = var.disable_api_termination
  hibernation                          = var.hibernation
  placement_group                      = var.placement_group
  host_id                              = var.host_id
  instance_initiated_shutdown_behavior = var.instance_initiated_shutdown_behavior
  placement_partition_number           = var.placement_partition_number
  get_password_data                    = var.get_password_data
  source_dest_check                    = var.source_dest_check
  ipv6_addresses                       = var.ipv6_addresses
  ipv6_address_count                   = var.ipv6_address_count
  enable_primary_ipv6                  = var.enable_primary_ipv6
  disable_api_stop                     = var.disable_api_stop

  metadata_options {
    http_endpoint               = var.metadata_options.http_endpoint
    http_put_response_hop_limit = var.metadata_options.http_put_response_hop_limit
    instance_metadata_tags      = var.metadata_options.instance_metadata_tags
    http_tokens                 = var.metadata_options.http_endpoint == "enabled" ? "required" : "optional"
  }

  root_block_device {
    volume_size           = var.root_block_device.volume_size
    volume_type           = var.root_block_device.volume_type
    delete_on_termination = var.root_block_device.delete_on_termination
    encrypted             = var.root_block_device.encrypted
    iops                  = var.root_block_device.iops
    throughput            = var.root_block_device.throughput
    kms_key_id            = var.root_block_device.kms_key_id != null ? var.root_block_device.kms_key_id : (var.vpc_id != null && var.use_customer_managed_kms ? aws_kms_key.instance["create"].id : null)
  }

  dynamic "ebs_block_device" {
    for_each = var.ebs_block_device
    content {
      device_name           = ebs_block_device.value.device_name
      volume_size           = ebs_block_device.value.volume_size
      volume_type           = ebs_block_device.value.volume_type
      delete_on_termination = ebs_block_device.value.delete_on_termination
      encrypted             = ebs_block_device.value.encrypted
      iops                  = ebs_block_device.value.iops
      snapshot_id           = ebs_block_device.value.snapshot_id
      throughput            = ebs_block_device.value.throughput
      kms_key_id            = ebs_block_device.value.kms_key_id != null ? ebs_block_device.value.kms_key_id : (var.vpc_id != null && var.use_customer_managed_kms ? aws_kms_key.instance["create"].id : null)
    }
  }

  dynamic "credit_specification" {
    for_each = length(var.credit_specification) > 0 ? [var.credit_specification] : []
    content {
      cpu_credits = credit_specification.value.cpu_credits
    }
  }

  dynamic "enclave_options" {
    for_each = length(var.enclave_options) > 0 ? [var.enclave_options] : []
    content {
      enabled = enclave_options.value.enabled
    }
  }

  dynamic "maintenance_options" {
    for_each = length(var.maintenance_options) > 0 ? [var.maintenance_options] : []
    content {
      auto_recovery = maintenance_options.value.auto_recovery
    }
  }

  dynamic "ephemeral_block_device" {
    for_each = var.ephemeral_block_device
    content {
      device_name  = ephemeral_block_device.value.device_name
      virtual_name = ephemeral_block_device.value.virtual_name
      no_device    = ephemeral_block_device.value.no_device
    }
  }

  dynamic "timeouts" {
    for_each = length(var.timeouts) > 0 ? [var.timeouts] : []
    content {
      create = timeouts.value.create
      update = timeouts.value.update
      delete = timeouts.value.delete
    }
  }
}
