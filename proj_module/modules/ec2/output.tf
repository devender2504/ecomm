output "instance_id" {
    value = aws_instance.ecomm_ec2.id
}

output "instance_id_public" {
    value = aws_instance.ecomm_ec2.public_ip
}
