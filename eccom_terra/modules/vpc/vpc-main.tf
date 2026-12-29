#Resources

resource "aws_vpc" "eccom-vpc" {
    cidr_block = var.cidr
    
    tags = {
      Name = "${var.vpc_name}"
    }
}


resource "aws_subnet" "eccom-public" {
  vpc_id     = aws_vpc.eccom-vpc.id
  cidr_block = "10.0.1.0/24"

  tags = {
    Name = "${var.vpc_name}-public-sub"
  }
}

resource "aws_internet_gateway" "eccom-ig" {
  vpc_id = aws_vpc.eccom-vpc.id

  tags = {
    Name = "${var.vpc_name}-ig-id"
  }
}

resource "aws_route_table" "eccom-rt" {
  vpc_id = aws_vpc.example.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.eccom-ig.id
  }

   tags = {
    Name = "${var.vpc_name}-rt-id"
  }
}

resource "aws_route_table_association" "eccom-rt-assoc" {
    subnet_id = aws_subnet.eccom-public.id
    route_table_id = aws_route_table.eccom-rt.id
}

resource "aws_security_group" "eccom-sg-public" {
  name        = "eccom-fe"
  description = "Allow SSH and HTTP"
  vpc_id      = aws_vpc.eccom-vpc.id

  tags = {
    Name = "${var.vpc_name}-sg-id"
  }
}

resource "aws_vpc_security_group_ingress_rule" "eccom-sg-assoc" {
  security_group_id = aws_security_group.eccom-sg-public.id
  count             = length(var.public-sg)
  cidr_ipv4         = var.public-sg[each.index].cidr
  from_port         = var.public-sg[each.index].port
  ip_protocol       = "tcp"
  to_port           = var.public-sg[each.index].port
}


resource "aws_vpc_security_group_egress_rule" "eccom-sg-outbond" {
  security_group_id = aws_security_group.ecomm_sg.id
  cidr_ipv4         = "0.0.0.0/0"
  ip_protocol      = "-1"
}


