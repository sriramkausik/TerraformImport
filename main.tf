
provider "aws" {
  region = "us-east-1"
  access_key = "AKIAYMLJCI33SPBLOV5S"
  secret_key = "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"

}
resource "aws_instance" "instance_1" {

  }

resource "aws_instance" "instance_2" {

  }
# aws_instance.my_server:
# resource "aws_instance" "my_server" {
#       ami                                  = "ami-0157af9aea2eef346"
# #     arn                                  = "arn:aws:ec2:us-east-1:565871520381:instance/i-0d855bfe87fc754c0"
# #     associate_public_ip_address          = true
# #     availability_zone                    = "us-east-1a"
# #     disable_api_stop                     = false
# #     disable_api_termination              = false
# #     ebs_optimized                        = false
# #     force_destroy                        = false
# #     get_password_data                    = false
# #     hibernation                          = false
# #     host_id                              = null
# #     iam_instance_profile                 = null
# #     id                                   = "i-0d855bfe87fc754c0"
# #     instance_initiated_shutdown_behavior = "stop"
# #     instance_lifecycle                   = null
# #     instance_state                       = "running"
#       instance_type                        = "t3.micro"
# #     ipv6_address_count                   = 0
# #     ipv6_addresses                       = []
# #     key_name                             = null
# #     monitoring                           = false
# #     outpost_arn                          = null
# #     password_data                        = null
# #     placement_group                      = null
# #     placement_group_id                   = null
# #     placement_partition_number           = 0
# #     primary_network_interface_id         = "eni-0b65fe52cffe1d244"
# #     private_dns                          = "ip-172-31-23-117.ec2.internal"
# #     private_ip                           = "172.31.23.117"
# #     public_dns                           = "ec2-3-91-216-89.compute-1.amazonaws.com"
# #     public_ip                            = "3.91.216.89"
# #     region                               = "us-east-1"
# #     secondary_private_ips                = []
#      security_groups                      = [
#          "launch-wizard-1",
#      ]
# #     source_dest_check                    = true
# #     spot_instance_request_id             = null
#      subnet_id                            = "subnet-0b2797594da2ef638"
#      tags                                 = {
#          "Name" = "Test"
#    }
# #     tags_all                             = {
# #         "Name" = "Test"
# #     }
# #     tenancy                              = "default"
# #     vpc_security_group_ids               = [
# #         "sg-0cde113b6c01322a6",
# #     ]

# #     capacity_reservation_specification {
# #         capacity_reservation_preference = "open"
# #     }

# #     cpu_options {
# #         amd_sev_snp      = null
# #         core_count       = 1
# #         threads_per_core = 1
# #     }

# #     credit_specification {
# #         cpu_credits = "standard"
# #     }

# #     enclave_options {
# #         enabled = false
# #     }

# #     maintenance_options {
# #         auto_recovery = "default"
# #     }

# #     metadata_options {
# #         http_endpoint               = "enabled"
# #         http_protocol_ipv6          = "disabled"
# #         http_put_response_hop_limit = 2
# #         http_tokens                 = "required"
# #         instance_metadata_tags      = "disabled"
# #     }

# #     primary_network_interface {
# #         delete_on_termination = true
# #         network_interface_id  = "eni-0b65fe52cffe1d244"
# #     }

# #     private_dns_name_options {
# #         enable_resource_name_dns_a_record    = true
# #         enable_resource_name_dns_aaaa_record = false
# #         hostname_type                        = "ip-name"
# #     }

# #     root_block_device {
# #         delete_on_termination = true
# #         device_name           = "/dev/xvda"
# #         encrypted             = false
# #         iops                  = 3000
# #         kms_key_id            = null
# #         tags                  = {}
# #         tags_all              = {}
# #         throughput            = 125
# #         volume_id             = "vol-0941714731c843954"
# #         volume_size           = 8
# #         volume_type           = "gp3"
# #     }

# #}
#      }
