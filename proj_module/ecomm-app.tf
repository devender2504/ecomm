module "eccom_vpc" {
  source             = "./modules/vpc"
  vpc_cidr           = "10.0.0.0/16"
  public_subnet_cidr = "10.0.1.0/24"
  availability_zone  = "ap-south-1a"
  vpc_name           = "ecom"
}


module "login_ec2" {
  source                 = "./modules/ec2"
  ami                    = "ami-0cd977c8141478382"
  instance_type          = "t3.micro"
  subnet_id              = module.eccom_vpc.public_subnet_id
  vpc_security_group_ids = [module.eccom_vpc.vpc_security_group_ids]
  key_name               = "test"
  user_data              = file("ecom.sh")
  instance_name          = "ecom"
}
