# Terraform Configuration for AWS ElastiCache Cluster
This Terraform configuration creates an AWS VPC, public subnet, and necessary networking components, then sets up a Valkey (Redis-compatible) ElastiCache cluster.

## Prerequisites
* AWS account with necessary permissions
* Terraform installed on your machine

## Usage
1. Clone the repository to your local machine.
2. Navigate to the repository directory in your terminal/command prompt.
3. Initialize the Terraform working directory by running `terraform init`.
4. Review the configuration files (`main.tf`, `variables.tf`, `output.tf`) to ensure they meet your requirements.
5. Apply the configuration by running `terraform apply`.
6. Verify the resources created in your AWS account.

## Configuration Files
* `main.tf`: Defines the AWS VPC, public subnet, networking components, security group, ElastiCache subnet group, and ElastiCache cluster.
* `variables.tf`: Defines input variables for the configuration.
* `output.tf`: Defines output values for the ElastiCache cluster ID, primary endpoint address, port number, VPC ID, and subnet ID.

## Resources Created
* VPC
* Public subnet
* Internet gateway
* Route table
* Route table association
* Security group
* ElastiCache subnet group
* ElastiCache cluster

## Output Values
* ElastiCache cluster ID
* Primary endpoint address
* Port number
* VPC ID
* Subnet ID

## Notes
* This configuration uses the AWS region "us-east-1".
* The VPC CIDR is set to "10.120.0.0/16" and the public subnet CIDR is set to "10.120.10.0/24".
* The security group allows inbound access on port 6379 (Valkey) and outbound access to all ports.
* The ElastiCache cluster uses the Valkey engine with the latest supported version, a node type of "cache.t3.micro", and a parameter group of "default.valkey7".