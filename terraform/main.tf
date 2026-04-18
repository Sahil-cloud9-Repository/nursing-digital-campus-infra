# VPC
resource "aws_vpc" "main" {
  cidr_block = var.vpc_cidr
  tags = {
    Name = "nursing-vpc"
  }
}

# Public Subnet
resource "aws_subnet" "public" {
  vpc_id                  = aws_vpc.main.id
  cidr_block              = var.public_subnet_cidr
  map_public_ip_on_launch = true

  tags = {
    Name = "public-subnet"
  }
}

# Private Subnet
resource "aws_subnet" "private" {
  vpc_id     = aws_vpc.main.id
  cidr_block = var.private_subnet_cidr

  tags = {
    Name = "private-subnet"
  }
}

# EC2 Instance
resource "aws_instance" "app" {
  ami           = "ami-0abcdef1234567890" # Replace with valid AMI
  instance_type = "t3.micro"
  subnet_id     = aws_subnet.private.id

  tags = {
    Name = "nursing-app-server"
  }
}iam_instance_profile = aws_iam_instance_profile.ssm_profile.name

tags = {
  Name       = "nursing-app-server"
  PatchGroup = "nursing-servers"
}