locals {
  # Naming conventions
  security_group_name = var.security_group_name
  instance_name       = try(var.instance_name, "hardened-ec2-instance-${substr(md5(var.ami), 0, 8)}")
  ssm_role_name       = try(var.ssm_role_name, "${local.instance_name}-ssm-role")
  ssm_profile_name    = try(var.ssm_instance_profile_name, "${local.instance_name}-ssm-profile")
  ssm_kms_policy_name = try(var.ssm_kms_policy_name, "${local.ssm_role_name}-kms-policy")
  kms_key_alias       = try(var.kms_key_alias, "alias/${local.instance_name}-key")
  key_name            = try(var.key_name, "${local.instance_name}-key")

  # Metadata options with conditional http_tokens
  metadata_options = {
    http_endpoint               = var.metadata_options.http_endpoint
    http_put_response_hop_limit = var.metadata_options.http_put_response_hop_limit
    instance_metadata_tags      = var.metadata_options.instance_metadata_tags
    http_tokens                 = var.metadata_options.http_endpoint == "enabled" ? "required" : null
  }
}
