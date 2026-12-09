resource "aws_ebs_volume" "ebs_vol_ecomm" {
  availability_zone = "ap-south-1a"
  size              = 40

  tags = {
    Name = "ebs_vol_ecomm"
  }
}


resource "aws_volume_attachment" "ebs_att" {
  device_name = "/dev/sdf"
  volume_id   = aws_ebs_volume.ebs_vol_ecomm.id
  instance_id = aws_instance.ecomm_instance_id.id
}