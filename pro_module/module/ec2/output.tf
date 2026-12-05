#Output
output "ec2_instance_id" {
    value = aws_instance.ecomm_ec2.id
}

output "ec2_public_ip_id" {
    value = aws_instance.ecomm_ec2.public_ip
}
