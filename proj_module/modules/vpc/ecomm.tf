#VPC
resource "aws_vpc" "ecom_vpc" {
  cidr_block       = var.vpc_cidr
  instance_tenancy = "default"

  tags = {
    Name = var.vpc_name
  }
}

#Public Subnet
resource "aws_subnet" "public_subnet_ecom" {
  vpc_id     = aws_vpc.ecom_vpc.id
  cidr_block = var.public_subnet_cidr
  map_public_ip_on_launch = "true"

  tags = {
    Name = "${var.vpc_name}-public_subnet_ecomm"
  }
}

#Internet Gateway
resource "aws_internet_gateway" "internet_gateway_ecom" {
  vpc_id = aws_vpc.ecom_vpc.id

  tags = {
    Name = "${var.vpc_name}-internet_gateway"
  }
}

#Route Table
resource "aws_route_table" "ecomm_rt" {
  vpc_id = aws_vpc.ecom_vpc.id

  route {
    cidr_block = "0.0.0.0/10"
    gateway_id = aws_internet_gateway.internet_gateway_ecom.id
  }
  tags = {
    Name = "${var.vpc_name}-public-route"
  }
}

#Route Table Association
resource "aws_route_table_association" "public_rt_assoc_ecomm" {
  subnet_id      = aws_subnet.public_subnet_ecom.id
  route_table_id = aws_route_table.ecomm_rt.id
}

#Security Groups
resource "aws_security_group" "public_sg_eccom" {
  name        = "${var.vpc_name}SG"
  description = "Allow Web Traffic"
  vpc_id      = aws_vpc.ecom_vpc.id

  tags = {
    Name = "${var.vpc_name}-public_sg"
  }
}

#Security Groups Assocation
resource "aws_vpc_security_group_ingress_rule" "public_sg_assoc_ecomm_shh" {
  security_group_id = aws_security_group.public_sg_eccom.id
  cidr_ipv4         = "0.0.0.0/0"
  from_port         = 22
  ip_protocol       = "tcp"
  to_port           = 22
}
resource "aws_vpc_security_group_ingress_rule" "public_sg_assoc_ecomm_http" {
  security_group_id = aws_security_group.public_sg_eccom.id
  cidr_ipv4         = "0.0.0.0/0"
  from_port         = 80
  ip_protocol       = "tcp"
  to_port           = 80
}
resource "aws_vpc_security_group_ingress_rule" "public_sg_assoc_ecomm_out" {
  security_group_id = aws_security_group.public_sg_eccom.id
  cidr_ipv4         = "0.0.0.0/0"
  from_port         = 0
  ip_protocol       = "tcp"
  to_port           = 65535
}


