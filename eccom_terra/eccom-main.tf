#VPC
module "eccom-vpc" {
    source = "./modules/vpc"
    cidr   = "10.0.0.0/16"
    public_subnet_cidr = "10.0.0.0/24"
    availability_zone = "ap-south-1a"
    public-sg = []
    vpc_name = "eccom"
}


module "eccom-ec2" {
  source = "./modules/ec2"

  ami                    = "ami-0cd977c8141478382"
  public-subnet-id       = module.eccom-vpc.public_subnet_cidr
  vpc_security_group_ids = [module.eccom-vpc.public_sg_id]

  key_name      = "test"
  user_data     = file("login.sh")
  Instance_name = "eccom"
}
