## Requirements

| Name | Version |
|------|---------|
| <a name="requirement_terraform"></a> [terraform](#requirement\_terraform) | >= 1.0 |
| <a name="requirement_aws"></a> [aws](#requirement\_aws) | >= 5.0 |

## Providers

| Name | Version |
|------|---------|
| <a name="provider_aws"></a> [aws](#provider\_aws) | >= 5.0 |

## Modules

No modules.

## Resources

| Name | Type |
|------|------|
| [aws_instance.instance](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/instance) | resource |

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| <a name="input_ami"></a> [ami](#input\_ami) | The AMI to use for the instance (default: n/a) | `string` | n/a | yes |
| <a name="input_associate_public_ip_address"></a> [associate\_public\_ip\_address](#input\_associate\_public\_ip\_address) | Whether to associate a public IP address with an instance in a VPC (default: null) | `bool` | `null` | no |
| <a name="input_availability_zone"></a> [availability\_zone](#input\_availability\_zone) | The availability zone to launch the instance in (default: null) | `string` | `null` | no |
| <a name="input_credit_specification"></a> [credit\_specification](#input\_credit\_specification) | Credit specification for burstable instances (default: {}) | <pre>object({<br/>    cpu_credits = optional(string, "standard")<br/>  })</pre> | `{}` | no |
| <a name="input_disable_api_stop"></a> [disable\_api\_stop](#input\_disable\_api\_stop) | Whether to disable API stop for the instance (default: false) | `bool` | `false` | no |
| <a name="input_disable_api_termination"></a> [disable\_api\_termination](#input\_disable\_api\_termination) | Whether to enable API termination protection (default: false) | `bool` | `false` | no |
| <a name="input_ebs_block_device"></a> [ebs\_block\_device](#input\_ebs\_block\_device) | Additional EBS block devices to attach to the instance (default: []) | <pre>list(object({<br/>    device_name           = string<br/>    volume_size           = number<br/>    volume_type           = optional(string, "gp2")<br/>    delete_on_termination = optional(bool, true)<br/>    encrypted             = optional(bool, true)<br/>    iops                  = optional(number)<br/>    snapshot_id           = optional(string)<br/>    throughput            = optional(number)<br/>  }))</pre> | `[]` | no |
| <a name="input_ebs_optimized"></a> [ebs\_optimized](#input\_ebs\_optimized) | Whether the instance is EBS optimized (default: true) | `bool` | `true` | no |
| <a name="input_enable_primary_ipv6"></a> [enable\_primary\_ipv6](#input\_enable\_primary\_ipv6) | Whether to assign an IPv6 address to the instance (default: null) | `bool` | `null` | no |
| <a name="input_enclave_options"></a> [enclave\_options](#input\_enclave\_options) | Enclave options for the instance (default: {}) | <pre>object({<br/>    enabled = optional(bool, false)<br/>  })</pre> | `{}` | no |
| <a name="input_ephemeral_block_device"></a> [ephemeral\_block\_device](#input\_ephemeral\_block\_device) | Ephemeral block device configurations (default: []) | <pre>list(object({<br/>    device_name  = string<br/>    virtual_name = optional(string)<br/>    no_device    = optional(bool)<br/>  }))</pre> | `[]` | no |
| <a name="input_get_password_data"></a> [get\_password\_data](#input\_get\_password\_data) | Whether to retrieve password data for Windows instances (default: false) | `bool` | `false` | no |
| <a name="input_hibernation"></a> [hibernation](#input\_hibernation) | Whether to enable hibernation (default: false) | `bool` | `false` | no |
| <a name="input_host_id"></a> [host\_id](#input\_host\_id) | The ID of the dedicated host to launch the instance on (default: null) | `string` | `null` | no |
| <a name="input_iam_instance_profile"></a> [iam\_instance\_profile](#input\_iam\_instance\_profile) | The IAM Instance Profile to launch the instance with (default: null) | `string` | `null` | no |
| <a name="input_instance_initiated_shutdown_behavior"></a> [instance\_initiated\_shutdown\_behavior](#input\_instance\_initiated\_shutdown\_behavior) | Shutdown behavior for the instance (default: null) | `string` | `null` | no |
| <a name="input_instance_type"></a> [instance\_type](#input\_instance\_type) | The type of instance to start (default: "t2.micro") | `string` | `"t2.micro"` | no |
| <a name="input_ipv6_address_count"></a> [ipv6\_address\_count](#input\_ipv6\_address\_count) | The number of IPv6 addresses to assign to the instance (default: null) | `number` | `null` | no |
| <a name="input_ipv6_addresses"></a> [ipv6\_addresses](#input\_ipv6\_addresses) | A list of IPv6 addresses to assign to the instance (default: []) | `list(string)` | `[]` | no |
| <a name="input_key_name"></a> [key\_name](#input\_key\_name) | Key name of the Key Pair to use for the instance (default: null) | `string` | `null` | no |
| <a name="input_maintenance_options"></a> [maintenance\_options](#input\_maintenance\_options) | Maintenance options for the instance (default: {}) | <pre>object({<br/>    auto_recovery = optional(string, "default")<br/>  })</pre> | `{}` | no |
| <a name="input_metadata_http_endpoint"></a> [metadata\_http\_endpoint](#input\_metadata\_http\_endpoint) | Whether the metadata service is available (default: "enabled") | `string` | `"enabled"` | no |
| <a name="input_metadata_http_put_response_hop_limit"></a> [metadata\_http\_put\_response\_hop\_limit](#input\_metadata\_http\_put\_response\_hop\_limit) | The desired HTTP PUT response hop limit for instance metadata requests (default: 1) | `number` | `1` | no |
| <a name="input_metadata_http_tokens"></a> [metadata\_http\_tokens](#input\_metadata\_http\_tokens) | The state of token usage for your instance metadata requests (default: "required") | `string` | `"required"` | no |
| <a name="input_metadata_instance_metadata_tags"></a> [metadata\_instance\_metadata\_tags](#input\_metadata\_instance\_metadata\_tags) | Whether to allow access to instance tags from the instance metadata service (default: "disabled") | `string` | `"disabled"` | no |
| <a name="input_monitoring"></a> [monitoring](#input\_monitoring) | If true, the launched EC2 instance will have detailed monitoring enabled (default: false) | `bool` | `false` | no |
| <a name="input_placement_group"></a> [placement\_group](#input\_placement\_group) | The placement group to launch the instance in (default: null) | `string` | `null` | no |
| <a name="input_placement_partition_number"></a> [placement\_partition\_number](#input\_placement\_partition\_number) | The placement partition number (default: null) | `number` | `null` | no |
| <a name="input_private_ip"></a> [private\_ip](#input\_private\_ip) | The private IP address to assign to the instance (default: null) | `string` | `null` | no |
| <a name="input_root_block_device"></a> [root\_block\_device](#input\_root\_block\_device) | Configuration for the root block device (default: {}) | <pre>object({<br/>    volume_size           = optional(number)<br/>    volume_type           = optional(string, "gp2")<br/>    delete_on_termination = optional(bool, true)<br/>    encrypted             = optional(bool, true)<br/>    iops                  = optional(number)<br/>    throughput            = optional(number)<br/>    kms_key_id            = optional(string)<br/>  })</pre> | `{}` | no |
| <a name="input_secondary_private_ips"></a> [secondary\_private\_ips](#input\_secondary\_private\_ips) | A list of secondary private IP addresses to assign to the instance (default: []) | `list(string)` | `[]` | no |
| <a name="input_source_dest_check"></a> [source\_dest\_check](#input\_source\_dest\_check) | Whether to enable source/destination checking (default: true) | `bool` | `true` | no |
| <a name="input_subnet_id"></a> [subnet\_id](#input\_subnet\_id) | The VPC Subnet ID to launch in (default: null) | `string` | `null` | no |
| <a name="input_tags"></a> [tags](#input\_tags) | A map of tags to assign to the resource (default: {}) | `map(string)` | `{}` | no |
| <a name="input_tenancy"></a> [tenancy](#input\_tenancy) | The tenancy of the instance (default: "default") | `string` | `"default"` | no |
| <a name="input_timeouts"></a> [timeouts](#input\_timeouts) | Timeouts for operations (default: {}) | <pre>object({<br/>    create = optional(string)<br/>    update = optional(string)<br/>    delete = optional(string)<br/>  })</pre> | `{}` | no |
| <a name="input_user_data"></a> [user\_data](#input\_user\_data) | The user data to provide when launching the instance (default: null) | `string` | `null` | no |
| <a name="input_user_data_replace_on_change"></a> [user\_data\_replace\_on\_change](#input\_user\_data\_replace\_on\_change) | Whether to replace the instance when user\_data changes (default: false) | `bool` | `false` | no |
| <a name="input_vpc_security_group_ids"></a> [vpc\_security\_group\_ids](#input\_vpc\_security\_group\_ids) | A list of security group IDs to associate with (default: []) | `list(string)` | `[]` | no |

## Outputs

| Name | Description |
|------|-------------|
| <a name="output_arn"></a> [arn](#output\_arn) | The ARN of the instance |
| <a name="output_associate_public_ip_address"></a> [associate\_public\_ip\_address](#output\_associate\_public\_ip\_address) | Whether a public IP address is associated |
| <a name="output_availability_zone"></a> [availability\_zone](#output\_availability\_zone) | The availability zone of the instance |
| <a name="output_credit_specification"></a> [credit\_specification](#output\_credit\_specification) | The credit specification of the instance |
| <a name="output_disable_api_stop"></a> [disable\_api\_stop](#output\_disable\_api\_stop) | Whether API stop is disabled |
| <a name="output_disable_api_termination"></a> [disable\_api\_termination](#output\_disable\_api\_termination) | Whether API termination is disabled |
| <a name="output_ebs_block_device"></a> [ebs\_block\_device](#output\_ebs\_block\_device) | The EBS block devices of the instance |
| <a name="output_ebs_optimized"></a> [ebs\_optimized](#output\_ebs\_optimized) | Whether the instance is EBS optimized |
| <a name="output_enclave_options"></a> [enclave\_options](#output\_enclave\_options) | The enclave options of the instance |
| <a name="output_ephemeral_block_device"></a> [ephemeral\_block\_device](#output\_ephemeral\_block\_device) | The ephemeral block devices of the instance |
| <a name="output_hibernation"></a> [hibernation](#output\_hibernation) | Whether hibernation is enabled |
| <a name="output_host_id"></a> [host\_id](#output\_host\_id) | The ID of the dedicated host |
| <a name="output_id"></a> [id](#output\_id) | The instance ID |
| <a name="output_instance_initiated_shutdown_behavior"></a> [instance\_initiated\_shutdown\_behavior](#output\_instance\_initiated\_shutdown\_behavior) | The shutdown behavior |
| <a name="output_instance_state"></a> [instance\_state](#output\_instance\_state) | The state of the instance |
| <a name="output_instance_type"></a> [instance\_type](#output\_instance\_type) | The type of the instance |
| <a name="output_ipv6_addresses"></a> [ipv6\_addresses](#output\_ipv6\_addresses) | The IPv6 addresses assigned to the instance |
| <a name="output_key_name"></a> [key\_name](#output\_key\_name) | The key name of the instance |
| <a name="output_maintenance_options"></a> [maintenance\_options](#output\_maintenance\_options) | The maintenance options of the instance |
| <a name="output_metadata_options"></a> [metadata\_options](#output\_metadata\_options) | The metadata options of the instance |
| <a name="output_monitoring"></a> [monitoring](#output\_monitoring) | Whether monitoring is enabled |
| <a name="output_placement_group"></a> [placement\_group](#output\_placement\_group) | The placement group of the instance |
| <a name="output_placement_partition_number"></a> [placement\_partition\_number](#output\_placement\_partition\_number) | The placement partition number |
| <a name="output_primary_network_interface_id"></a> [primary\_network\_interface\_id](#output\_primary\_network\_interface\_id) | The primary network interface ID |
| <a name="output_private_dns"></a> [private\_dns](#output\_private\_dns) | The private DNS name assigned to the instance |
| <a name="output_private_ip"></a> [private\_ip](#output\_private\_ip) | The private IP address assigned to the instance |
| <a name="output_public_dns"></a> [public\_dns](#output\_public\_dns) | The public DNS name assigned to the instance |
| <a name="output_public_ip"></a> [public\_ip](#output\_public\_ip) | The public IP address assigned to the instance |
| <a name="output_root_block_device"></a> [root\_block\_device](#output\_root\_block\_device) | The root block device of the instance |
| <a name="output_secondary_private_ips"></a> [secondary\_private\_ips](#output\_secondary\_private\_ips) | The secondary private IP addresses assigned to the instance |
| <a name="output_security_groups"></a> [security\_groups](#output\_security\_groups) | The associated security groups |
| <a name="output_source_dest_check"></a> [source\_dest\_check](#output\_source\_dest\_check) | Whether source/destination checking is enabled |
| <a name="output_subnet_id"></a> [subnet\_id](#output\_subnet\_id) | The VPC subnet ID |
| <a name="output_tags_all"></a> [tags\_all](#output\_tags\_all) | A map of tags assigned to the resource |
| <a name="output_tenancy"></a> [tenancy](#output\_tenancy) | The tenancy of the instance |
| <a name="output_user_data_replace_on_change"></a> [user\_data\_replace\_on\_change](#output\_user\_data\_replace\_on\_change) | Whether user data replacement on change is enabled |
| <a name="output_vpc_security_group_ids"></a> [vpc\_security\_group\_ids](#output\_vpc\_security\_group\_ids) | The associated VPC security group IDs |
