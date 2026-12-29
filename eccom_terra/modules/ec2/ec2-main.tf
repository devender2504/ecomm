#Resources

resource "aws_instance" "eccom-ec2" {
  ami           = var.ami
  instance_type = "t3.micro"
  subnet_id     = var.public-subnet-id
  vpc_security_group_ids = var.vpc_security_group_ids
  key_name = var.key_name

  tags = {
    Name = "${var.Instance_name}"
  }
}

