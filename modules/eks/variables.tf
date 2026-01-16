variable "eks_cluster_name" {
  description = "name of the cluster"
  type = string
}

variable "eks_version" {
  description = "version of eks"
  type = string
}

variable "environment" {
  description = "the environmnet"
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



variable "private_subnet_ids" {
  description = "List of private subnet IDs for the EKS cluster"
  type        = list(string)
}

variable "public_subnet_ids" {
  description = "List of public subnet IDs for the EKS cluster"
  type        = list(string)
}

