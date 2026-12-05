#Variable
variable "vpc_cidr" {
    description = "CIDR Block for the VPC"
    type = string
}

variable "vpc_name" {
    description = "VPC Name"
    type = string
}

variable "public_subnet_cidr" {
    description = "CIDR Block for the Public Subnet "
    type = string
}

variable "availability_zone" {
    description = "Availability Zone for the Public Subnet"
    type = string
}

