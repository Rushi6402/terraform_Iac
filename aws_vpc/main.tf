resource "aws_vpc" "my_vpc" {
    cidr_block = "10.0.0.0/16"
    tags = {
        Name = "my_vpc"
    
    }
}



resource "aws_subnet" "private-subnet" {
    cidr_block = "10.0.1.0/24"
    vpc_id = aws_vpc.my_vpc.id
    tags = {
        Name = "private-subnet"
    }
}


resource "aws_subnet" "public_subnet" {
  cidr_block = "10.0.2.0/24"
  vpc_id = aws_vpc.my_vpc.id
  tags = {
    Name = "public-subnet"
  }
}

resource "aws_internet_gateway" "my-internet-gateway" {
  vpc_id = aws_vpc.my_vpc.id
  tags = {
    Name = "my-internet-gatway"
  }
}

resource "aws_route_table" "my-route" {
    vpc_id = aws_vpc.my_vpc.id

    route {
        cidr_block = "0.0.0.0/0"
        gateway_id = aws_internet_gateway.my-internet-gateway.id
    }
  
}

resource "aws_route_table_association" "public_subnet" {
    route_table_id = aws_route_table.my-route.id
    subnet_id = aws_subnet.public_subnet.id
  
}


resource "aws_instance" "my-server" {
    ami = "ami-01a00762f46d584a1"
    instance_type = "t3.micro"
    subnet_id = aws_subnet.public_subnet.id
    
    tags = {
      Name = "ec2 in public subenet"
    }
  
}