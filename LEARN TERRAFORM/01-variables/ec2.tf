resource = "aws_instance" "mongodb"{
    instance_type = var.instance_type
    ami = var.ami.id
    vpc_security_group_ids = [aws_security_group.monogodb.id]

    tags = var.ec2_tags
}

