variable "project_name" {
  type = string
  default = "easyshop"
}

variable "environment" {
  type = string
  default = "dev"
}

# Networking variables
variable "vpc_cidr" {
  type = string
  default = "10.0.0.0/16"
}

variable "azs" {
  type = list(string)
  default = [ "eu-central-1a", "eu-central-1b", "eu-central-1c" ]
}

variable "public_subnets" {
  type = list(string)
  default = [ "10.0.1.0/24", "10.0.2.0/24" ]
}

variable "private_subnets" {
  type = list(string)
  default = [ "10.0.10.0/24", "10.0.11.0/24" ]
}

# Compute variables
variable "instance_type" {
  type = string
  default = "t3.micro"
}

variable "key_name" {
  type = string
  default = "easyshop-key"
}

