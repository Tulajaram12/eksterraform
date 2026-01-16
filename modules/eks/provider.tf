############################################
# Kubernetes provider (after cluster creation)
############################################

terraform {
  required_providers {
    aws = {
      source = "hashicorp/aws"
    }

    kubernetes = {
      source = "hashicorp/kubernetes"
    }

    helm = {
      source = "hashicorp/helm"
    }

    kubectl = {
      source = "gavinbunney/kubectl"
    }
  }
}

#data "aws_eks_cluster" "this" {
#  name = aws_eks_cluster.this.name
#}
#
#data "aws_eks_cluster_auth" "this" {
#  name = aws_eks_cluster.this.name
#}


#provider "kubernetes" {
#    # Ensure the provider waits for cluster creation
# #alias                  = "eks"
#  host                   = data.aws_eks_cluster.this.endpoint
#  cluster_ca_certificate = base64decode(data.aws_eks_cluster.this.certificate_authority[0].data)
#  token                  = data.aws_eks_cluster_auth.this.token
#
#  # Ensure the provider waits for cluster creation
#}

############################################
# Helm provider (after cluster creation)
############################################
#provider "helm" {
#  kubernetes = {
#    host                   = data.aws_eks_cluster.this.endpoint
#    cluster_ca_certificate = base64decode(data.aws_eks_cluster.this.certificate_authority[0].data)
#    token                  = data.aws_eks_cluster_auth.this.token
#  }
#
#  # Ensure Helm provider waits for cluster creation
#}




####USE THIS 
#provider "helm" {
#  kubernetes = {
#    host                   = aws_eks_cluster.this.endpoint
#    cluster_ca_certificate = base64decode(aws_eks_cluster.this.certificate_authority[0].data)
#    
#    exec = {
#      api_version = "client.authentication.k8s.io/v1beta1"
#      command     = "aws"
#      args        = ["eks", "get-token", "--cluster-name", aws_eks_cluster.this.name]
#    }
#  }
#}



#provider "kubectl" {
#  host                   = data.aws_eks_cluster.this.endpoint
#  cluster_ca_certificate = base64decode(data.aws_eks_cluster.this.certificate_authority[0].data)
#  token                  = data.aws_eks_cluster_auth.this.token

#}
