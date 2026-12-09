#VPC Module
module "ecomm_vpc" {
  source = "./modules/vpc"
  vpc_cidr = "10.0.0.0/16"
  vpc_name = "ecomm"
  public_subnet_cidr = "10.0.1.0/24"
  availability_zone = "ap-south-1a"
}

#EC2 Module
module "ecomm_ec2" {
  source  = "./modules/ec2"
  ami = "ami-0cd977c8141478382"
  instance_type = "t3.micro"
  subnet_id = module.ecomm_vpc.public_subnet_id
  vpc_security_group_ids = [module.ecomm_vpc.public_sg_id]
  key_name = "test"
  user_data = file("ebs_shell.sh")
  instance_name = "ecomm"
}

output "ecomm_instance_id" {
    value = module.ecomm_ec2.ec2_public_ip_id
}
