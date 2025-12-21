check "dns_support_check" {
  assert {
    condition     = aws_vpc.vpc.enable_dns_support
    error_message = "[SECURITY] DNS support disabled can prevent proper name resolution, leading to security misconfigurations. Enable DNS support"
  }
}

check "dns_hostnames_check" {
  assert {
    condition     = aws_vpc.vpc.enable_dns_hostnames
    error_message = "[SECURITY] DNS hostnames disabled can cause connectivity issues and security gaps. Enable DNS hostnames"
  }
}