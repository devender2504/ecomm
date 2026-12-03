#Output
output "vpc_id" {
  value = aws_vpc.ecom_vpc.id
}

output "public_subnet_id" {
  value = aws_subnet.public_subnet_ecom.id
}

output "public_sg_id" {
  value = aws_security_group.public_sg_eccom.id
}
