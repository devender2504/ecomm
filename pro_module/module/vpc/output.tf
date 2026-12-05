#VPC
output "vpc_id" {
    value = aws_vpc.ecomm_vpc.id
}

output "public_subnet_id" {
    value = aws_subnet.public_subnet_ecomm.id
}

output "public_sg_id" {
    value = aws_security_group.ecomm_sg.id
}
