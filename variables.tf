variable "vpc_name" {
  type = string
  default = "aidevops-vpc-valkey"
}

variable "public_subnet_name" {
  type = string
  default = "aidevops-vpc-valkey-pubsubnet"
}

variable "security_group_name" {
  type = string
  default = "aidevops-sg-valkey"
}

variable "elasticache_subnet_group_name" {
  type = string
  default = "aidevops-valkey-subnetgrp"
}

variable "elasticache_cluster_name" {
  type = string
  default = "aidevops-valkey-cluster"
}

variable "vpc_cidr" {
  type = string
  default = "10.100.0.0/16"
}

variable "public_subnet_cidr" {
  type = string
  default = "10.100.10.0/24"
}

variable "engine" {
  type = string
  default = "valkey"
}

variable "engine_version" {
  type = string
  default = "latest"
}

variable "node_type" {
  type = string
  default = "cache.t3.micro"
}

variable "num_cache_nodes" {
  type = number
  default = 1
}

variable "parameter_group_name" {
  type = string
  default = "default.valkey7"
}

variable "port" {
  type = number
  default = 6379
}