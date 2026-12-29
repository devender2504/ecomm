#Output
output "vpc_id" {
  value = aws_vpc.eccom-vpc.id
}

output "public_subnet_cidr" {
    value = aws_subnet.eccom-public.id
}

output "public_sg_id" {
    value = aws_security_group.eccom-sg-public.id
}