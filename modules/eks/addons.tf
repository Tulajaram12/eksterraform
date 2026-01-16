#data "aws_eks_cluster" "this" {
#  name = aws_eks_cluster.this.name
#}

#data "aws_eks_cluster_auth" "this" {
#  name = aws_eks_cluster.this.name
#}

#provider "kubernetes" {
#  host                   = data.aws_eks_cluster.this.endpoint
#  cluster_ca_certificate = base64decode(
#    data.aws_eks_cluster.this.certificate_authority[0].data
#  )
#  token = data.aws_eks_cluster_auth.this.token
#}

#provider "helm" {
#  kubernetes {
#    host                   = data.aws_eks_cluster.this.endpoint
#    cluster_ca_certificate = base64decode(
#      data.aws_eks_cluster.this.certificate_authority[0].data
#    )
#    token = data.aws_eks_cluster_auth.this.token
#  }
#}


resource "aws_eks_addon" "kube_proxy" {
  cluster_name = aws_eks_cluster.this.name
  addon_name   = "kube-proxy"

  resolve_conflicts_on_create = "OVERWRITE"
  resolve_conflicts_on_update = "OVERWRITE"
}

resource "aws_eks_addon" "node_monitoring" {
  cluster_name = aws_eks_cluster.this.name
  addon_name   = "amazon-cloudwatch-observability"

  resolve_conflicts_on_create = "OVERWRITE"
  resolve_conflicts_on_update = "OVERWRITE"
  depends_on = [
    aws_eks_node_group.this
  ]
}

resource "aws_eks_addon" "vpc_cni" {
  cluster_name = aws_eks_cluster.this.name
  addon_name   = "vpc-cni"

  resolve_conflicts_on_create = "OVERWRITE"
  resolve_conflicts_on_update = "OVERWRITE"
}

resource "aws_eks_addon" "coredns" {
  cluster_name = aws_eks_cluster.this.name
  addon_name   = "coredns"

  resolve_conflicts_on_create = "OVERWRITE"
  resolve_conflicts_on_update = "OVERWRITE"

  depends_on = [
    aws_eks_node_group.this
  ]
}

resource "aws_eks_addon" "pod_identity" {
  cluster_name = aws_eks_cluster.this.name
  addon_name   = "eks-pod-identity-agent"

  resolve_conflicts_on_create = "OVERWRITE"
  resolve_conflicts_on_update = "OVERWRITE"
}








######HELM ADDONS
#resource "helm_release" "metrics_server" {
#  name       = "metrics-server"
#  namespace  = "kube-system"
#  repository = "https://kubernetes-sigs.github.io/metrics-server/"
#  chart      = "metrics-server"
#
#  set = [
#    {
#      name  = "args[0]"
#      value = "--kubelet-insecure-tls"
#    }
#  ]
#
#  depends_on = [
#    aws_eks_node_group.this,
#  ]
#}




# External DNS (Helm + IRSA)
############################

#resource "helm_release" "external_dns" {
#  name       = "external-dns"
#  namespace  = "kube-system"
#  repository = "https://kubernetes-sigs.github.io/external-dns/"
#  chart      = "external-dns"
#
#  set = [
#    {
#      name  = "serviceAccount.create"
#      value = "true"
#    },
#    {
#      name  = "serviceAccount.name"
#      value = "external-dns"
#    },
#    {
#      name  = "serviceAccount.annotations.eks\\.amazonaws\\.com/role-arn"
#      value = aws_iam_role.external_dns.arn
#    },
#    {
#      name  = "provider"
#      value = "aws"
#    },
#    {
#     name  = "policy"
#      value = "sync"
#    }
#  ]
#
#  depends_on = [
#    aws_iam_role_policy_attachment.external_dns,
#    aws_eks_node_group.this,
#  ]
#}
#
#
#
#############################
## Helm deployment of EBS CSI Driver
#############################
#resource "helm_release" "ebs_csi_driver" {
#  name       = "aws-ebs-csi-driver"
#  namespace  = "kube-system"
#  repository = "https://kubernetes-sigs.github.io/aws-ebs-csi-driver"
#  chart      = "aws-ebs-csi-driver"
#  version    = "2.26.1" # Use latest stable
#
#  set = [
#    {
#      name  = "controller.serviceAccount.create"
#      value = "true"
#    },
#    {
#      name  = "controller.serviceAccount.name"
#      value = "ebs-csi-controller-sa"
#    },
#    {
#      name  = "controller.serviceAccount.annotations.eks\\.amazonaws\\.com/role-arn"
#      value = aws_iam_role.ebs_csi_driver.arn
#    }
#  ]
#
#  depends_on = [
#    aws_eks_node_group.this
#  ]
#}
