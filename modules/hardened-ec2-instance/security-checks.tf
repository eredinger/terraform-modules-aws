check "imds_v2_check" {
  assert {
    condition     = aws_instance.instance.metadata_options[0].http_tokens == "required"
    error_message = "[SECURITY] IMDSv1 is vulnerable to SSRF attacks. Enforce IMDSv2 (CVE-2021-27090)"
  }
}

check "encryption_check" {
  assert {
    condition     = aws_instance.instance.root_block_device.encrypted && alltrue([for device in aws_instance.instance.ebs_block_device : device.encrypted])
    error_message = "[SECURITY] Unencrypted EBS volumes can lead to data exposure. Ensure all volumes are encrypted (various CVEs)"
  }
}