# Terraform Configuration for Valkey ElastiCache Cluster
This repository contains Terraform configuration files to create a Valkey ElastiCache cluster on AWS.

## Prerequisites
* Terraform installed on your machine
* AWS account with necessary credentials

## Step-by-Step Instructions
1. Clone the repository to your local machine
2. Navigate to the repository directory
3. Initialize Terraform using `terraform init`
4. Review the Terraform plan using `terraform plan`
5. Apply the Terraform configuration using `terraform apply`

## Terraform Files
The repository contains three Terraform files:
* `main.tf`: defines the AWS resources to be created
* `variables.tf`: defines input variables for the Terraform configuration
* `output.tf`: defines output values for the created resources

## Created Resources
The Terraform configuration creates the following resources:
* VPC with CIDR block 10.120.0.0/16
* Public subnet with CIDR block 10.120.10.0/24
* Internet Gateway
* Route Table
* Route Table Association
* Security group allowing inbound access on port 6379 and outbound access to all ports
* ElastiCache subnet group
* Valkey ElastiCache cluster with one cache node

## Output Values
The Terraform configuration outputs the following values:
* ElastiCache cluster ID
* Primary endpoint address
* Port number
* VPC ID
* Subnet ID

## Example Usage
To use this Terraform configuration, simply clone the repository, initialize Terraform, review the plan, and apply the configuration. The output values will be displayed after applying the configuration.