# VPC 
resource "aws_vpc" "my_vpc" {

    cidr_block = "var.vpc_cidr"
    tags = {
        Name = "${var.environment}-vpc"
    }
}

# Subnet
resource "aws_subnet" "public"{

    count = length(var.subnet_cidr)
    vpc_id = aws_vpc.my_vpc.id
    cidr_block = var.subnet_cidr[count.index]
    availability_zone = var.availability_zone[count.index]
    map_public_ip_on_launch = true

    tags = {
        Name = "${var.environment}-subnet-${count.index+1}"
    }
}

# Internet GateWay
resource "aws_internet_gateway" "my_vpc_IGW" {
    vpc_id = aws_vpc.my_vpc.id

    tags = {
        Name = "${var.environment}-IGW"
    }
  
}

# Route table
resource "aws_route_table" "my_vpc_rt" {
    vpc_id = aws_vpc.my_vpc.id

    tags = {
        Name = "${var.environment}-RT"
    }
  
}

# Route
resource "aws_route" "my_vpc_route" {
    route_table_id = aws_route_table.my_vpc_rt.id
    destination_cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.my_vpc_IGW.id
  
}

# Route Association
resource "aws_route_table_association" "route_assoc" {
    count = length(aws_subnet.public)
    subnet_id = aws_subnet.public[count.index].id
    route_table_id = aws_route_table.my_vpc_rt.id
  
}

# Security group
resource "aws_security_group" "web" {
    name = "${var.environment}-web-SG"
    description = "Allow HTTP"
    vpc_id = aws_vpc.my_vpc.id

    ingress {
        description = "Allow http"
        from_port = 80
        to_port = 80
        protocol = "tcp"
        cidr_blocks = [ "0.0.0.0/0" ]
    }
    egress {
        description = "Allow outbond"
        from_port = 0
        to_port = 0
        protocol = -1
        cidr_blocks = [ "0.0.0.0/0" ]
    }
  
}