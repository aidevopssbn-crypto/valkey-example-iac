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

variable "elasticache_cluster_name" {
  type = string
  default = "aidevops-valkey-cluster"
}

variable "elasticache_subnet_group_name" {
  type = string
  default = "aidevops-valkey-subnetgrp"
}

variable "vpc_cidr" {
  type = string
  default = "10.120.0.0/16"
}

variable "public_subnet_cidr" {
  type = string
  default = "10.120.10.0/24"
}