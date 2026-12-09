#VPC
resource "aws_vpc" "ecomm_vpc" {
  cidr_block       = var.vpc_cidr
  instance_tenancy = "default"

  tags = {
    Name = "${var.vpc_name}-ecomm_vpc"
  }
}

#Public Subnet
resource "aws_subnet" "public_subnet_ecomm" {
  vpc_id     = aws_vpc.ecomm_vpc.id
  cidr_block = var.public_subnet_cidr
  availability_zone = var.availability_zone
  map_public_ip_on_launch = true

  tags = {
    Name = "${var.vpc_name}-ecomm_public_subnet"
  }
}

#internet_gateway
resource "aws_internet_gateway" "aws_internet_gateway_ecomm" {
  vpc_id = aws_vpc.ecomm_vpc.id

  tags = {
    Name = "${var.vpc_name}-ecomm_internet_gateway"
  }
}


#Route Table
resource "aws_route_table" "ecomm_rt" {
  vpc_id = aws_vpc.ecomm_vpc.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.aws_internet_gateway_ecomm.id
  }
   tags = {
    Name = "${var.vpc_name}-ecomm_rt"
  }
}

#Route Table Association
resource "aws_route_table_association" "ecomm_rt_assoc" {
  subnet_id      = aws_subnet.public_subnet_ecomm.id
  route_table_id = aws_route_table.ecomm_rt.id
}


#Security Group 
resource "aws_security_group" "ecomm_sg" {
  name        = "${var.vpc_name}-SG"
  description = "Allow Public Traffic"
  vpc_id      = aws_vpc.ecomm_vpc.id

  tags = {
    Name = "${var.vpc_name}-ecomm_sg"
  }
}

#Security Group Assoc
resource "aws_vpc_security_group_ingress_rule" "ecomm_sg_assoc_shh" {
  security_group_id = aws_security_group.ecomm_sg.id
  cidr_ipv4         = "0.0.0.0/0"
  from_port         = 22
  ip_protocol       = "tcp"
  to_port           = 22
}
resource "aws_vpc_security_group_ingress_rule" "ecomm_sg_assoc_http" {
  security_group_id = aws_security_group.ecomm_sg.id
  cidr_ipv4         = "0.0.0.0/0"
  from_port         = 80
  ip_protocol       = "tcp"
  to_port           = 80
}

resource "aws_vpc_security_group_ingress_rule" "ecomm_sg_assoc_outbon" {
  security_group_id = aws_security_group.ecomm_sg.id
  cidr_ipv4         = "0.0.0.0/0"
  from_port         = 0
  ip_protocol       = "tcp"
  to_port           = 65535
}

