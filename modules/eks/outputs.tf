### EKS Cluster outputs

output "eks_cluster_id" {
  description = "The ID of the EKS cluster"
  value       = aws_eks_cluster.this.id
}

output "eks_cluster_name" {
  description = "The name of the EKS cluster"
  value       = aws_eks_cluster.this.name
}

output "eks_cluster_arn" {
  description = "The ARN of the EKS cluster"
  value       = aws_eks_cluster.this.arn
}

output "eks_cluster_endpoint" {
  description = "The endpoint for the Kubernetes API server"
  value       = aws_eks_cluster.this.endpoint
}

output "eks_cluster_certificate_authority" {
  description = "The certificate authority data for the EKS cluster"
  value       = aws_eks_cluster.this.certificate_authority[0].data
}

output "eks_cluster_version" {
  description = "The Kubernetes version of the EKS cluster"
  value       = aws_eks_cluster.this.version
}

### Node IAM Role

output "eks_node_role_arn" {
  description = "IAM Role ARN used by EKS worker nodes"
  value       = aws_iam_role.eks_node_role.arn
}

output "eks_cluster_role_arn" {
  description = "IAM Role ARN used by EKS cluster control plane"
  value       = aws_iam_role.eks_cluster_role.arn
}

### External DNS Role (if used)
output "external_dns_role_arn" {
  description = "IAM Role ARN for External DNS"
  value       = try(aws_iam_role.external_dns.arn, "")
}
