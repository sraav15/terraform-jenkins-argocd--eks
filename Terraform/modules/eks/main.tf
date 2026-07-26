module "eks" {

  source  = "terraform-aws-modules/eks/aws"
  version = "~> 20.0"

  cluster_name    = var.cluster_name
  cluster_version = "1.31"

  vpc_id     = var.vpc_id
  subnet_ids = var.public_subnets

  cluster_endpoint_public_access  = true
  cluster_endpoint_private_access = true


  enable_cluster_creator_admin_permissions = true

 node_security_group_additional_rules = {

    ingress_nodeport = {
      description = "Allow NodePort traffic"
      protocol    = "tcp"
      from_port   = 30000
      to_port     = 32767
      type        = "ingress"
      cidr_blocks = ["0.0.0.0/0"]
    }

  }


  eks_managed_node_groups = {

    worker = {

      desired_size = 2
      min_size     = 1
      max_size     = 3

      instance_types = [
        "t3.medium"
      ]

    }

  }

}