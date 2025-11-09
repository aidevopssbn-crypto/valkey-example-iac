provider "aws" {
  region = "us-east-1"
}

resource "aws_vpc" "valkey_vpc" {
  cidr_block = var.vpc_cidr
  tags = {
    Name = var.vpc_name
  }
}

resource "aws_subnet" "valkey_public_subnet" {
  vpc_id            = aws_vpc.valkey_vpc.id
  cidr_block        = var.public_subnet_cidr
  availability_zone = "us-east-1a"
  tags = {
    Name = var.public_subnet_name
  }
}

resource "aws_internet_gateway" "valkey_igw" {
  vpc_id = aws_vpc.valkey_vpc.id
  tags = {
    Name = "aidevops-igw-valkey"
  }
}

resource "aws_route_table" "valkey_route_table" {
  vpc_id = aws_vpc.valkey_vpc.id
  tags = {
    Name = "aidevops-rt-valkey"
  }
}

resource "aws_route" "valkey_route" {
  route_table_id         = aws_route_table.valkey_route_table.id
  destination_cidr_block = "0.0.0.0/0"
  gateway_id             = aws_internet_gateway.valkey_igw.id
}

resource "aws_route_table_association" "valkey_route_table_assoc" {
  subnet_id      = aws_subnet.valkey_public_subnet.id
  route_table_id = aws_route_table.valkey_route_table.id
}

resource "aws_security_group" "valkey_sg" {
  name        = var.security_group_name
  description = "Allow inbound access on port 6379 and outbound access to all ports"
  vpc_id      = aws_vpc.valkey_vpc.id
  ingress {
    from_port   = 6379
    to_port     = 6379
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }
  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
  tags = {
    Name = var.security_group_name
  }
}

resource "aws_elasticache_subnet_group" "valkey_subnet_group" {
  name        = var.elasticache_subnet_group_name
  description = "ElastiCache subnet group"
  subnet_ids = [aws_subnet.valkey_public_subnet.id]
}

resource "aws_elasticache_cluster" "valkey_cluster" {
  cluster_id           = var.elasticache_cluster_name
  engine               = var.engine
  engine_version       = var.engine_version
  node_type            = var.node_type
  num_cache_nodes       = var.num_cache_nodes
  parameter_group_name = var.parameter_group_name
  subnet_group_name    = var.elasticache_subnet_group_name
  security_group_ids   = [aws_security_group.valkey_sg.id]
  port                 = var.port
}