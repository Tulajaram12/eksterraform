module "vpc" {
  source = "../../modules/vpc"

  # VPC main CIDR and tags
  cidr_block = var.cidr_block
  vpc_tags   = var.vpc_tags
  availability_zones   = var.availability_zones
  public_subnet_cidrs  = var.public_subnet_cidrs
  private_subnet_cidrs = var.private_subnet_cidrs

}

module "eks" {
  source = "../../modules/eks"
  eks_cluster_name = var.eks_cluster_name 
  eks_version = var.eks_version
  environment       = var.environment
  service_ipv4_cidr = var.service_ipv4_cidr
  cluster_role_name = var.cluster_role_name
  node_role_name = var.node_role_name
  private_subnet_ids = module.vpc.private_subnet_ids
  public_subnet_ids = module.vpc.public_subnet_ids
}
