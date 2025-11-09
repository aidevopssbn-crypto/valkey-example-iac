provider "aws" {
  region = "us-east-1"
}

resource "aws_vpc" "this" {
  cidr_block = "10.120.0.0/16"
  tags = {
    Name = "aidevops-vpc-valkey"
  }
}

resource "aws_subnet" "this" {
  vpc_id            = aws_vpc.this.id
  cidr_block        = "10.120.10.0/24"
  availability_zone = "us-east-1a"
  tags = {
    Name = "aidevops-vpc-valkey-pubsubnet"
  }
}

resource "aws_internet_gateway" "this" {
  vpc_id = aws_vpc.this.id
  tags = {
    Name = "aidevops-igw"
  }
}

resource "aws_route_table" "this" {
  vpc_id = aws_vpc.this.id
  tags = {
    Name = "aidevops-rt"
  }
}

resource "aws_route" "this" {
  route_table_id         = aws_route_table.this.id
  destination_cidr_block = "0.0.0.0/0"
  gateway_id             = aws_internet_gateway.this.id
}

resource "aws_route_table_association" "this" {
  subnet_id      = aws_subnet.this.id
  route_table_id = aws_route_table.this.id
}

resource "aws_security_group" "this" {
  name        = "aidevops-sg-valkey"
  description = "Allow inbound access on port 6379 and outbound access to all ports"
  vpc_id      = aws_vpc.this.id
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
    Name = "aidevops-sg-valkey"
  }
}

resource "aws_elasticache_subnet_group" "this" {
  name        = "aidevops-valkey-subnetgrp"
  description = "ElastiCache subnet group"
  subnet_ids = [aws_subnet.this.id]
}

resource "aws_elasticache_cluster" "this" {
  cluster_id           = "aidevops-valkey-cluster"
  engine               = "valkey"
  engine_version        = "latest"
  node_type            = "cache.t3.micro"
  num_cache_nodes      = 1
  parameter_group_name = "default.valkey7"
  port                 = 6379
  subnet_group_name    = aws_elasticache_subnet_group.this.name
  security_group_ids   = [aws_security_group.this.id]
}