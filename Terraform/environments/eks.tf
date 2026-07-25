module "eks" {

  source = "../modules/eks"

  cluster_name = "ultimate-eks"

  vpc_id = module.vpc.vpc_id

  public_subnets = module.subnets.public_subnets

}