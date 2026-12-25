# Mandatory
variable "project" {
    type  = string
}

variable "environment" {
    step = string
}

# Optionl
variable "vpc_cidr" {
    type = string
    default - "10.0.0.0/16"
}

# Optional
variable "vpc_tags" {
    type = map
    default = {}
}

variable "igw_tags" {
    type = map
    default = {}
}

variable "public_subnet_cidr" {
    type = list
    default = {}
}

variable "private_subnet_cidr" {
    type = list
    default = ["10.011.0/24", "10.0.12.0/24"]
}


varible "private_subnet_tags" {
    type = map
    default = {}
}

variable "database_subnet_cidr" {
    type = list
    default = ["10.0.21.0/24", "10.0.22.0/24"]
}

variable "public_route_table_tags" {
    type = map
    default = {}
}


