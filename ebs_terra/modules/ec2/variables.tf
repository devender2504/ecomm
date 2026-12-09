#Variable
variable "ami" {
    description = "Ami to use for the instance"
    type        = string
}

variable "instance_type" {
    description = "Type Instance Type"
    type        = string
}

variable "subnet_id" {
  description = "Subnet ID to launch the instance in"
  type        = string
}

variable "key_name" {
    description = "EC2 key Pair"
    type        = string
}

variable "vpc_security_group_ids" {
    description = "Add Security Ids"
    type        = list(string)
}

variable "user_data" {
    description = "Add User Data"
    type        = string
}

variable "instance_name" {
  description = "Name of EC2 instance"
  type        = string
}

