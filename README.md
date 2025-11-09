# Terraform Configuration for Valkey ElastiCache Cluster
This Terraform configuration creates a Valkey ElastiCache cluster in AWS, along with the necessary networking components.

## Prerequisites
* AWS account with the necessary credentials
* Terraform installed on your machine

## Usage
1. Initialize the Terraform working directory by running `terraform init`
2. Review the configuration by running `terraform plan`
3. Apply the configuration by running `terraform apply`

## Configuration
The configuration consists of three separate Terraform files:
* `main.tf`: defines the resources to be created
* `variables.tf`: defines the input variables for the configuration
* `output.tf`: defines the output values for the created resources

## Created Resources
* VPC with CIDR block 10.120.0.0/16
* Public subnet with CIDR block 10.120.10.0/24
* Internet Gateway
* Route Table
* Route Table Association
* Security Group allowing inbound access on port 6379 and outbound access to all ports
* ElastiCache subnet group
* Valkey ElastiCache cluster with the following configuration:
	+ Engine: valkey
	+ Engine version: latest supported version
	+ Node type: cache.t3.micro
	+ Number of cache nodes: 1
	+ Parameter group: default.valkey7
	+ Subnet group: aidevops-valkey-subnetgrp
	+ Security group: aidevops-sg-valkey

## Output
The configuration outputs the following values:
* ElastiCache cluster ID
* Primary endpoint address
* Port number
* VPC ID
* Subnet ID

## Files
* `main.tf`: contains the main Terraform configuration
* `variables.tf`: contains the input variables for the configuration
* `output.tf`: contains the output values for the created resources

## Example Use Case
This configuration can be used to create a Valkey ElastiCache cluster in AWS, along with the necessary networking components, and output the cluster ID, primary endpoint address, port number, VPC ID, and subnet ID.