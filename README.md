# Terraform Configuration for Valkey ElastiCache Cluster
This repository contains Terraform configuration files to create a Valkey (Redis-compatible) ElastiCache cluster in AWS.

## Prerequisites
* AWS account with necessary permissions
* Terraform installed on your machine
* AWS region set to "us-east-1"

## Terraform Files
The configuration is split into three separate files:
* `main.tf`: defines the infrastructure resources
* `variables.tf`: defines input variables
* `output.tf`: defines output values

## Resources Created
The configuration creates the following resources:
* VPC
* Public subnet
* Internet Gateway
* Route Table
* Route Table Association
* Security Group
* ElastiCache subnet group
* ElastiCache cluster

## Configuration Details
* VPC name: aidevops-vpc-valkey
* Public subnet name: aidevops-vpc-valkey-pubsubnet
* Security group name: aidevops-sg-valkey
* ElastiCache subnet group name: aidevops-valkey-subnetgrp
* ElastiCache cluster name: aidevops-valkey-cluster
* VPC CIDR: 10.100.0.0/16
* Public subnet CIDR: 10.100.10.0/24
* ElastiCache cluster configuration:
	+ Engine: valkey
	+ Engine version: latest supported version
	+ Node type: cache.t3.micro
	+ Number of cache nodes: 1
	+ Parameter group: default.valkey7
	+ Subnet group: aidevops-valkey-subnetgrp
	+ Security group: aidevops-sg-valkey

## Output Values
The configuration defines the following output values:
* ElastiCache cluster ID
* Primary endpoint address
* Port number
* VPC ID
* Subnet ID

## Usage
1. Initialize the Terraform working directory by running `terraform init`
2. Review the configuration by running `terraform plan`
3. Apply the configuration by running `terraform apply`