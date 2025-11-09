variable "vpc_name" {
  default = "aidevops-vpc-valkey"
}

variable "public_subnet_name" {
  default = "aidevops-vpc-valkey-pubsubnet"
}

variable "security_group_name" {
  default = "aidevops-sg-valkey"
}

variable "elasticache_subnet_group_name" {
  default = "aidevops-valkey-subnetgrp"
}

variable "elasticache_cluster_name" {
  default = "aidevops-valkey-cluster"
}

variable "vpc_cidr" {
  default = "10.120.0.0/16"
}

variable "public_subnet_cidr" {
  default = "10.120.10.0/24"
}

variable "engine" {
  default = "valkey"
}

variable "engine_version" {
  default = "latest"
}

variable "node_type" {
  default = "cache.t3.micro"
}

variable "num_cache_nodes" {
  default = 1
}

variable "parameter_group_name" {
  default = "default.valkey7"
}

variable "port" {
  default = 6379
}