data "aws_caller_identity" "current" {}

data "aws_ami" "validation" {
  filter {
    name   = "image-id"
    values = [var.ami]
  }
}