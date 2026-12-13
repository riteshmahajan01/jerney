# Jeerny EKS Cluster - Auto Mode

data "aws_availability_zones" "available" {
    filter {
        name = "opt-in-status"
        values = ["opt-in-not-required"]
    }
}

locals {
  azs = slice(data.aws_availability_zones.available.names,0,2)
}

#---VPC---
module "vpc" {
    source = "terraform-aws-modules/vpc/aws"
    version = "~>6.9.0"

    name = "${var.cluster_name}-vpc"
    cidr = var.vpc_cidr

    azs             = local.azs
    private_subnets = [for k,v in local.azs : cidrsubnet(var.vpc_cidr, 4, k)]
    public_subnets  = [for k,v in local.azs : cidrsubnet(var.vpc_cidr, 8, k+48)]

    enable_nat_gateway = true
    single_nat_gateway = true  # Cost-saving for dev; use per AZ for prod

    # tags required for EKS Auto Mode to discover subnets
    public_subnet_tags = {
        "kubernetes.io/role/elb" = 1
    }

    private_subnet_tags = {
        "kubernetes.io/role/internal-elb" = 1
    }
}

# --------- EKS Cluster (Auto Node)-----------------

module "eks" {
  source  = "terraform-aws-modules/eks/aws"
  version = "21.30.2"

  name               = var.cluster_name
  kubernetes_version = var.cluster_version

  # EKS Auto Mode
  compute_config = {
    enabled    = true
    node_pools = ["general-purpose", "system"]
  }

  # Networking
  vpc_id     = module.vpc.vpc_id
  subnet_ids = module.vpc.private_subnets

  # API endpoint access
  endpoint_public_access  = true
  endpoint_private_access = true

  # Authentication
  authentication_mode = "API"
  enable_cluster_creator_admin_permissions = true

  # Encryption
  encryption_config = {
    resources = ["secrets"]
  }

  # Control plane logs
  enabled_log_types = [
    "api",
    "audit",
    "authenticator",
    "controllerManager",
    "scheduler"
  ]
}
