data "aws_ami" "openvpn" {
  owners           = ["444663524611"]
  most_recent      = true

/* 
  filter {
    name   = "name"
    values = ["OpenVPN Access Server Community Image-06c307df-*"]
  } */

  filter {
    name   = "image-id"
    values = ["ami-06c307dffbcd15307"]
  }


  filter {
    name   = "root-device-type"
    values = ["ebs"]
  }

  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }
}

data "aws_ssm_parameter" "vpn_sg_id" {
  name = "/${var.project}/${var.environment}/vpn_sg_id"
}

data "aws_ssm_parameter" "public_subnet_ids" {
  name = "/${var.project}/${var.environment}/public_subnet_ids"
}