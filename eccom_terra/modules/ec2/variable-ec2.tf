#Variable

variable "ami" {
    description = "Please Input AMI Id"
}

variable "public-subnet-id" {
    description = "Please Input Subent id"
    type = string

}

variable "key_name" {
    description = "Please Input Key "
    type = string
}

variable "Instance_name" {
    description = "Please Input Instance name "
    type = string
}


variable "vpc_security_group_ids" {
  description = "Security Group For Instance"
  type        = list(string)
}

variable "user_data" {
  description = "User Data"
  type = string
}

