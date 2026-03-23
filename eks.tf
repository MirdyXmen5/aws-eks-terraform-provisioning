module "eks" {
  source  = "terraform-aws-modules/eks/aws"
  version = "~> 19.0"

  cluster_name    = var.cluster_name
  cluster_version = "1.28"

  vpc_id                   = module.vpc.vpc_id
  subnet_ids               = module.vpc.private_subnets # Сажаем ноды в сеть!
  control_plane_subnet_ids = module.vpc.public_subnets

  # Создаем группу нодов (Worker Nodes)
  eks_managed_node_groups = {
    general_nodes = {
      min_size     = 1
      max_size     = 3
      desired_size = 2

      instance_types = ["t3.medium"]
      capacity_type  = "ON_DEMAND"
    }
  }

  cluster_endpoint_public_access = true # управление кластером с ноута
}