

#####vpc.tf
variable "cidr_block" {
  description = "CIDR block for the VPC"
  type        = string
}

variable "vpc_tags" {
  description = "Name tag for the VPC"
  type        = string
}




####subnets.tf
variable "public_subnet_cidrs" {
  description = "List of CIDR blocks for public subnets"
  type        = list(string)
}

variable "private_subnet_cidrs" {
  description = "List of CIDR blocks for private subnets"
  type        = list(string)
}

variable "availability_zones" {
  description = "List of availability zones to use for subnets"
  type        = list(string)
}




######providers.tf
variable "aws_region" {
  type        = string
  description = "AWS region"
}

variable "aws_access_key" {
  type        = string
  sensitive   = true
  description = "AWS access key"
}

variable "aws_secret_key" {
  type        = string
  sensitive   = true
  description = "AWS secret key"
}

variable "environment" {
  description = "Deployment environment (dev, stage, prod)"
  type        = string
}




####Cluster.tf

variable "eks_cluster_name" {
  description = "the clsuetr name"
  type = string
}

variable "eks_version" {
  description = "version of eks"
  type = string
}

variable "service_ipv4_cidr" {
  description = "The CIDR range used by the EKS service network (usually 10.100.0.0/16)"
  type        = string
}

variable "cluster_role_name" {
  description = "IAM role name for the EKS control plane"
  type        = string
}

variable "node_role_name" {
  description = "IAM role name for the EKS worker nodes"
  type        = string
}

#variable "private_subnet_ids" {
#  description = "List of private subnet IDs for the EKS cluster"
#  type        = list(string)
#}

#variable "public_subnet_ids" {
#  description = "List of public subnet IDs for the EKS cluster"
#  type        = list(string)
#}

