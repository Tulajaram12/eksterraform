resource "aws_eks_cluster" "this" {
  name     = var.eks_cluster_name
  version = var.eks_version
  role_arn = aws_iam_role.eks_cluster_role.arn
  upgrade_policy {
    support_type = "STANDARD"
  }
  #bootstrap_cluster_creator_admin_permissions = true
  access_config {
    authentication_mode = "API_AND_CONFIG_MAP"
  }
  zonal_shift_config {
    enabled = true
  }
  #deletion_protection = false
  #tags = {
  #  Name        = var.eks_cluster_name
  #  Environment = var.environment
  #}
  vpc_config {
    subnet_ids = var.private_subnet_ids
    endpoint_private_access = true
    endpoint_public_access  = true
    public_access_cidrs = ["0.0.0.0/0"]
  }
  kubernetes_network_config {
    ip_family         = "ipv4"
  }  
  enabled_cluster_log_types = [
    "api",
    "audit",
    "authenticator",
    "controllerManager",
    "scheduler"
  ]
  depends_on = [
    aws_iam_role_policy_attachment.eks_cluster_policy
  ]
}




