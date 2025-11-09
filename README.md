# Terraform Configuration for AWS Valkey ElastiCache Cluster
This Terraform configuration creates a Valkey (Redis-compatible) ElastiCache cluster on AWS, along with the necessary networking components.

## Step 1: Prerequisites
Ensure you have the following:
- Terraform installed
- AWS account with necessary credentials

## Step 2: Create Terraform Files
Create the following files:
- `main.tf`: defines the AWS resources to be created
- `variables.tf`: defines the input variables for the configuration
- `output.tf`: defines the output values for the created resources

## Step 3: Configure AWS Region and Provider
Specify the AWS region as "us-east-1" in the `main.tf` file.

## Step 4: Create VPC and Subnet
Create a VPC with the name "aidevops-vpc-valkey" and a public subnet with the name "aidevops-vpc-valkey-pubsubnet".

## Step 5: Create Internet Gateway, Route Table, and Route Table Association
Create the necessary networking components, including an Internet Gateway, Route Table, and Route Table Association.

## Step 6: Create Security Group
Create a security group with the name "aidevops-sg-valkey" and allow inbound access on port 6379 (Valkey) and outbound access to all ports.

## Step 7: Create ElastiCache Subnet Group and Cluster
Create an ElastiCache subnet group with the name "aidevops-valkey-subnetgrp" and a Valkey (Redis-compatible) ElastiCache cluster with the name "aidevops-valkey-cluster".

## Step 8: Define Outputs
Define the output values for the created resources, including:
- ElastiCache cluster ID
- Primary endpoint address
- Port number
- VPC ID
- Subnet ID

## Usage
To use this Terraform configuration, follow these steps:
1. Initialize the Terraform working directory: `terraform init`
2. Review the execution plan: `terraform plan`
3. Apply the configuration: `terraform apply`