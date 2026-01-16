resource "aws_eks_node_group" "this" {
  cluster_name  = aws_eks_cluster.this.name
  node_role_arn = aws_iam_role.eks_node_role.arn
  subnet_ids  = var.private_subnet_ids 

  scaling_config {
    desired_size = 2
    max_size     = 3
    min_size     = 1
  }

  launch_template {
    id      = aws_launch_template.eks_nodes.id
    version = aws_launch_template.eks_nodes.latest_version
  }

  lifecycle {
    create_before_destroy = true
  }

  tags = {
    Name        = "eks-node-group"
    Environment = var.environment
  }

}
