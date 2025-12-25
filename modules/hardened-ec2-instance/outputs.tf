output "arn" {
  description = "The ARN of the instance"
  value       = aws_instance.instance.arn
}

output "associate_public_ip_address" {
  description = "Whether a public IP address is associated"
  value       = aws_instance.instance.associate_public_ip_address
}

output "availability_zone" {
  description = "The availability zone of the instance"
  value       = aws_instance.instance.availability_zone
}

output "credit_specification" {
  description = "The credit specification of the instance"
  value       = aws_instance.instance.credit_specification
}

output "disable_api_stop" {
  description = "Whether API stop is disabled"
  value       = aws_instance.instance.disable_api_stop
}

output "disable_api_termination" {
  description = "Whether API termination is disabled"
  value       = aws_instance.instance.disable_api_termination
}

output "ebs_block_device" {
  description = "The EBS block devices of the instance"
  value       = aws_instance.instance.ebs_block_device
}

output "ebs_optimized" {
  description = "Whether the instance is EBS optimized"
  value       = aws_instance.instance.ebs_optimized
}


output "enclave_options" {
  description = "The enclave options of the instance"
  value       = aws_instance.instance.enclave_options
}


output "ephemeral_block_device" {
  description = "The ephemeral block devices of the instance"
  value       = aws_instance.instance.ephemeral_block_device
}

output "hibernation" {
  description = "Whether hibernation is enabled"
  value       = aws_instance.instance.hibernation
}

output "host_id" {
  description = "The ID of the dedicated host"
  value       = aws_instance.instance.host_id
}

output "id" {
  description = "The instance ID"
  value       = aws_instance.instance.id
}


output "instance_initiated_shutdown_behavior" {
  description = "The shutdown behavior"
  value       = aws_instance.instance.instance_initiated_shutdown_behavior
}

output "instance_state" {
  description = "The state of the instance"
  value       = aws_instance.instance.instance_state
}

output "instance_type" {
  description = "The type of the instance"
  value       = aws_instance.instance.instance_type
}

output "ipv6_addresses" {
  description = "The IPv6 addresses assigned to the instance"
  value       = aws_instance.instance.ipv6_addresses
}

output "key_name" {
  description = "The key name of the instance"
  value       = aws_instance.instance.key_name
}

output "maintenance_options" {
  description = "The maintenance options of the instance"
  value       = aws_instance.instance.maintenance_options
}

output "metadata_options" {
  description = "The metadata options of the instance"
  value       = aws_instance.instance.metadata_options
}

output "monitoring" {
  description = "Whether monitoring is enabled"
  value       = aws_instance.instance.monitoring
}



output "placement_group" {
  description = "The placement group of the instance"
  value       = aws_instance.instance.placement_group
}

output "placement_partition_number" {
  description = "The placement partition number"
  value       = aws_instance.instance.placement_partition_number
}

output "primary_network_interface_id" {
  description = "The primary network interface ID"
  value       = aws_instance.instance.primary_network_interface_id
}

output "private_dns" {
  description = "The private DNS name assigned to the instance"
  value       = aws_instance.instance.private_dns
}

output "private_ip" {
  description = "The private IP address assigned to the instance"
  value       = aws_instance.instance.private_ip
}

output "public_dns" {
  description = "The public DNS name assigned to the instance"
  value       = aws_instance.instance.public_dns
}

output "public_ip" {
  description = "The public IP address assigned to the instance"
  value       = aws_instance.instance.public_ip
}

output "root_block_device" {
  description = "The root block device of the instance"
  value       = aws_instance.instance.root_block_device
}

output "secondary_private_ips" {
  description = "The secondary private IP addresses assigned to the instance"
  value       = aws_instance.instance.secondary_private_ips
}

output "security_groups" {
  description = "The associated security groups"
  value       = aws_instance.instance.security_groups
}

output "source_dest_check" {
  description = "Whether source/destination checking is enabled"
  value       = aws_instance.instance.source_dest_check
}

output "subnet_id" {
  description = "The VPC subnet ID"
  value       = aws_instance.instance.subnet_id
}

output "tags_all" {
  description = "A map of tags assigned to the resource"
  value       = aws_instance.instance.tags_all
}

output "tenancy" {
  description = "The tenancy of the instance"
  value       = aws_instance.instance.tenancy
}



output "user_data_replace_on_change" {
  description = "Whether user data replacement on change is enabled"
  value       = aws_instance.instance.user_data_replace_on_change
}

output "vpc_security_group_ids" {
  description = "The associated VPC security group IDs"
  value       = aws_instance.instance.vpc_security_group_ids
}


output "security_group_id" {
  description = "The ID of the created security group"
  value       = try(aws_security_group.instance["create"].id, null)
}

output "security_group_arn" {
  description = "The ARN of the created security group"
  value       = try(aws_security_group.instance["create"].arn, null)
}

output "security_group_name" {
  description = "The name of the created security group"
  value       = try(aws_security_group.instance["create"].name, null)
}

output "kms_key_id" {
  description = "The ID of the created KMS key for encryption"
  value       = try(aws_kms_key.instance["create"].id, null)
}

output "kms_key_arn" {
  description = "The ARN of the created KMS key for encryption"
  value       = try(aws_kms_key.instance["create"].arn, null)
}

output "kms_key_alias" {
  description = "The alias of the created KMS key for encryption"
  value       = try(aws_kms_alias.instance["create"].name, null)
}

output "monitoring_warning" {
  description = "Warning if detailed monitoring is not enabled."
  value       = var.monitoring ? "" : "We recommend enabling detailed monitoring for better observability."
}

output "ssm_instance_profile_name" {
  description = "The name of the created SSM instance profile"
  value       = try(aws_iam_instance_profile.ssm[0].name, null)
}

output "ssm_role_name" {
  description = "The name of the created SSM IAM role"
  value       = try(aws_iam_role.ssm[0].name, null)
}
