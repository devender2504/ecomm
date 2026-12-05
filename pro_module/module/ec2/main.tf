#EC2
resource "aws_instance" "ecomm_ec2" {
  ami           = var.ami
  instance_type = var.instance_type
  key_name      = var.key_name
  subnet_id     = var.subnet_id
  user_data     = var.user_data

  tags = {
    Name = "${var.instance_name}_ecomm_ec2"
  }
}

