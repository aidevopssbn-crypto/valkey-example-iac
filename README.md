# Terraform Configuration for AWS Valkey ElastiCache Cluster
This Terraform configuration creates a Valkey (Redis-compatible) ElastiCache cluster on AWS, along with the necessary networking components.

## Prerequisites
* AWS account with necessary credentials
* Terraform installed on your machine

## Usage
1. Clone the repository to your local machine.
2. Navigate to the repository directory.
3. Initialize Terraform using `terraform init`.
4. Apply the Terraform configuration using `terraform apply`.
5. Verify the resources created using `terraform show`.

## Resources Created
* VPC (aidevops-vpc-valkey)
* Public Subnet (aidevops-vpc-valkey-pubsubnet)
* Internet Gateway
* Route Table
* Route Table Association
* Security Group (aidevops-sg-valkey)
* ElastiCache Subnet Group (aidevops-valkey-subnetgrp)
* ElastiCache Cluster (aidevops-valkey-cluster)

## Configuration Files
* main.tf: Defines the AWS resources to be created.
* variables.tf: Defines the input variables for the Terraform configuration.
* output.tf: Defines the output values for the Terraform configuration.

## Outputs
* ElastiCache Cluster ID
* Primary Endpoint Address
* Port Number
* VPC ID
* Subnet ID

## Notes
* The configuration uses the us-east-1 AWS region.
* The VPC CIDR is 10.120.0.0/16.
* The Public Subnet CIDR is 10.120.10.0/24.
* The Security Group allows inbound access on port 6379 (Valkey) and outbound access to all ports.
* The ElastiCache Cluster uses the valkey engine with the latest supported version, and a single cache.t3.micro node.