#Output

output "instance_id" {
  value = aws_instance.eccom-ec2.id
}

output "instance_ip" {
  value = aws_instance.eccom-ec2.public_ip
}

