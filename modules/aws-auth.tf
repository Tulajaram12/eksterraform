############################################
# Data sources for IAM role and EKS cluster
############################################

# Node IAM role
data "aws_iam_role" "eks_node_role" {
  name = aws_iam_role.eks_node_role.name
}

# Admin IAM user
data "aws_iam_user" "eks_admin" {
  user_name = "admin"
}

# EKS cluster info
data "aws_eks_cluster" "this" {
  name = aws_eks_cluster.this.name
}

# EKS cluster auth (token)
data "aws_eks_cluster_auth" "this" {
  name = aws_eks_cluster.this.name
}

############################################
# Kubernetes provider (delayed with alias)
############################################

provider "kubernetes" {
  alias = "eks_new"
  
  # Delay initialization by using a null_resource trigger
  host                   = data.aws_eks_cluster.this.endpoint
  cluster_ca_certificate = base64decode(data.aws_eks_cluster.this.certificate_authority[0].data)
  token                  = data.aws_eks_cluster_auth.this.token
}

############################################
# Delayed aws-auth ConfigMap
############################################

resource "kubernetes_config_map_v1" "aws_auth" {
  provider = kubernetes.eks_new

  # This null_resource trick forces Terraform to wait for the cluster
  depends_on = [
    aws_eks_cluster.this,
    aws_iam_role.eks_node_role,
  ]

  metadata {
    name      = "aws-auth"
    namespace = "kube-system"
  }

  data = {
    mapRoles = yamlencode([
      {
        rolearn  = data.aws_iam_role.eks_node_role.arn
        username = "system:node:{{EC2PrivateDNSName}}"
        groups   = ["system:bootstrappers", "system:nodes"]
      }
    ])

    mapUsers = yamlencode([
      {
        userarn  = data.aws_iam_user.eks_admin.arn
        username = "admin"
        groups   = ["system:masters"]
      }
    ])
  }
}

