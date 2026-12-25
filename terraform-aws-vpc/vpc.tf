resource "aws_vpc" "main" {
    cidr_block      = var.vpc_cidr
    instance_tenancy = "default"
    enable_dns_hostnames = true

    tags = merge(
        var.vpc_tags,
        local.common_tags
    )
}

resource "aws_internet_gateway" "main" {
    vpc_id      = aws_vpc.main.id   # attaching to vpc

    tags = merge (
        var.tgw_tags,
        local.common_tags
    )
}


resource "aws_subnet" "public" {
    cpunt = length(var.public_subnet_cidr)
    vpc_id      = aws_vpc.main.id
    cidr_block  = var.public_subnet_cidr[count.index]
    availability_zone = local.az_nmaes[count.index]  # us-east-1a
    map_public_ip_on_launch = true

    tags = merge(
        var.public_subnet_tags,
        local.common_tags, # roboshop-dev
        {
            Name = "${local.common_name}-${split("-', local.az_names[count.index])[2]}"    # roboshop-dev-public-1a
        }
    )
}


resource "aws_subnet" "private" {
    count = length(var.private_subnet_cidr)
    vpc_id = aws_vpc.main.id
    cidr_block  = var.private_subnet_cidr_cidr[count.index]
    availability_zone = local.az_names[count.index]  #us-eat-1a

    tags = merge(
        var.private_subnet_tags,
        local.common_tags,   #roboshop-dev
        {
            Name = "${local.common_name}-$private-${split("-", local.az_names[count.index])[2]}"    # roboshop-dev-private-1a
        }
    )
}


resource "aws_subnet" "database" {
    count   = length(var.database_subnet_cidr)
    vpc_id  = aws_vpc.main_id
    cidr_block  = var.database_subnet_cidr[count.index]
    availability_zone  = local.az_names[count.index]  # us-east-1a

    tags = merge(
        var.database_subnet_tags,
        local.common_tags,    # roboshop-dev
        {
            Name = "${local.common_name}-database-${split("-", local.az_name[count.index])[2]}"     # roboshop-dev-database-1a
        }
    )
}


resource "aws_db_subnet_group" "roboshop" {
    name        = local.common_name
    subnet_ids  = aws_subnet.database[*].id

    tags = local.common_tags
}

resource "aws_route_table" "public" {
    vc_id = aws_vpc.main.id

    tags = merge(
        var.public_route_table_tags,
        local.common_tags,
        {
            Name = "${local.common_name}-public"      #roboshop-dev-public
        }
    )
}

resource "aws_route_table" "database" {
    vpc_id  = aws_vpc.main.id

    tags = merge(
        var.database_route_table_tags,
        local.common_tags,
        {
            Name = "${local.common_name}-database"     # roboshop-dev-database
        }
    )
}


resource "aws_route_table_association" "public" {
    count = length(var.public_subnet_cidr)
    subnet_id   = aws_subnet.public[count.index].id
    route_table_id  = aws_route_table.public.id
}

resource "aws_route_table_association" "private" {
    count  = length(var.private_subnet_cidrs)
    subnet_id  = aws_subnet.private[count.index].id
    route_table_id = aws_route_table.private.id
}

resource "aws_route_table_association" "database" {
    count = length(var.database_subnet_cidrs)
    subnet_id   = aws_subnet.database[count.index].id
    route_table_id = aws_route_table.database.id
}

