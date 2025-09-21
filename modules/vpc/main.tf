resource "aws_vpc" "main" {
  cidr_block = var.cidr_block

  tags = {
    Name       = "${var.environment}-${var.service_name}"
    Terraform = "true"
    Environment = var.environment
  }
}


resource "aws_internet_gateway" "igw" {
  vpc_id = aws_vpc.main.id
  tags = {
    Name       = "${var.environment}-${var.service_name}-igw"
    Terraform = "true"
    Environment = var.environment
  }
}

resource "aws_subnet" "private" {
  count                   = length(var.private_subnets)
  vpc_id                  = aws_vpc.main.id
  cidr_block              = element(var.private_subnets, count.index)
  availability_zone       = element(var.azs, count.index)
  map_public_ip_on_launch = false

  tags = {
    Name       = "${var.environment}-${var.service_name}-private-${count.index + 1}"
    Terraform = "true"
    Environment = var.environment
  }
}

resource "aws_subnet" "public" {
  count                   = length(var.public_subnets)
  vpc_id                  = aws_vpc.main.id
  cidr_block              = element(var.public_subnets, count.index)
  availability_zone       = element(var.azs, count.index)
  map_public_ip_on_launch = true

  tags = {
    Name       = "${var.environment}-${var.service_name}-public-${count.index + 1}"
    Terraform = "true"
    Environment = var.environment
  }
}

resource "aws_route_table" "public" {
  vpc_id = aws_vpc.main.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.igw.id
  }
  tags = {
    Name       = "${var.environment}-${var.service_name}-public-rt"
    Terraform = "true"
    Environment = var.environment
  }
}
