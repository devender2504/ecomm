variable cidr {
    description = "Please Input CIDR Block"
}

variable "public_subnet_cidr" {
    description = "Please Input CIDR Block ip"
}

variable "vpc_name" {
    description = "Please Input Vpc Name"
}

variable "availability_zone" {
    description = "Please Input AZ"
}

variable "public-sg" {
    type = list(object({
      port = number
      cidr = string
    }))
    default = [ 
      {port = 22,cidr = "0.0.0.0/0"},
      {port = 80,cidr = "0.0.0.0/0"},
     ]
}
