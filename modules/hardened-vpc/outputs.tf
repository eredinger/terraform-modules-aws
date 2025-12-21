
output "arn" {
  description = "The ARN of the VPC"
  value       = aws_vpc.vpc.arn
}

output "cidr_block" {
  description = "The CIDR block of the VPC"
  value       = aws_vpc.vpc.cidr_block
}

output "default_network_acl_id" {
  description = "The ID of the network ACL created by default on VPC creation"
  value       = aws_vpc.vpc.default_network_acl_id
}

output "default_route_table_id" {
  description = "The ID of the route table created by default on VPC creation"
  value       = aws_vpc.vpc.default_route_table_id
}

output "default_security_group_id" {
  description = "The ID of the security group created by default on VPC creation"
  value       = aws_vpc.vpc.default_security_group_id
}

output "enable_dns_hostnames" {
  description = "Whether or not the VPC has DNS hostname support"
  value       = aws_vpc.vpc.enable_dns_hostnames
}

output "enable_dns_support" {
  description = "Whether or not the VPC has DNS support"
  value       = aws_vpc.vpc.enable_dns_support
}

output "id" {
  description = "The ID of the VPC"
  value       = aws_vpc.vpc.id
}

output "instance_tenancy" {
  description = "The tenancy options for instances launched into the VPC"
  value       = aws_vpc.vpc.instance_tenancy
}

output "ipv6_association_id" {
  description = "The association ID for the IPv6 CIDR block"
  value       = aws_vpc.vpc.ipv6_association_id
}

output "ipv6_cidr_block" {
  description = "The IPv6 CIDR block"
  value       = aws_vpc.vpc.ipv6_cidr_block
}

output "main_route_table_id" {
  description = "The ID of the main route table associated with this VPC"
  value       = aws_vpc.vpc.main_route_table_id
}

output "owner_id" {
  description = "The ID of the AWS account that owns the VPC"
  value       = aws_vpc.vpc.owner_id
}

output "tags_all" {
  description = "A map of tags assigned to the resource"
  value       = aws_vpc.vpc.tags_all
}

