# launchtemplate.tf
data "aws_ssm_parameter" "eks_ami" {
  name = "/aws/service/eks/optimized-ami/1.34/amazon-linux-2023/x86_64/standard/recommended/image_id"
}


resource "aws_launch_template" "eks_nodes" {
  name_prefix   = "launchtemplate-eks-node"
  image_id      = data.aws_ssm_parameter.eks_ami.value
  instance_type = "t3.medium"
    user_data = base64encode(<<-EOF
    MIME-Version: 1.0
    Content-Type: multipart/mixed; boundary="BOUNDARY"

    --BOUNDARY
    Content-Type: application/node.eks.aws

    ---
    apiVersion: node.eks.aws/v1alpha1
    kind: NodeConfig
    spec:
      cluster:
        apiServerEndpoint: ${aws_eks_cluster.this.endpoint}
        certificateAuthority: ${aws_eks_cluster.this.certificate_authority[0].data}
        cidr: "172.20.0.0/16" 
        name: ${var.eks_cluster_name}
    --BOUNDARY--
  EOF
  )    
  block_device_mappings {
    device_name = "/dev/xvda"
    ebs {
      volume_size = 20
      volume_type = "gp3"
    }
  }

  tag_specifications {
    resource_type = "instance"
    tags = {
      Name        = "launchtemplate-eks-node"
      Environment = var.environment
    }
  }

  lifecycle {
    create_before_destroy = true
  }
}
