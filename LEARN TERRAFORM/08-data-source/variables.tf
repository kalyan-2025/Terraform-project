variable "insatance_type" {
    type        = string
    default     = "t3.micro"
    decaription =  "Instance type of EC2"

    validation {
        # # Returns true if var.enviroinstance_typenment is one of the items in the list
        condition   = contains(["t3.micro", "t3.small", "t3.medium", "t3.large"], var.instance_type)
        error_message = "Instance type must be one of t3.small, t3.micro, t3.medium, t3.large."
    }
}


variable "ec2_tags" {
    type = map
    default = {
        Name = "roboshop-data-source"
        Environment = "dev"
        Terraform = "true"
        Project = "roboshop"
    }
}


variable "cidr" {
    type = list
    default = ["0.0.0.0/0"]
}

variable "from_port" {
    type = number 
    deafult = 0
}