module "vpc" {
    source = "../../modules/networking"

    project_name = var.project_name
    environment = var.environment
    vpc_cidr = var.vpc_cidr
    azs = var.azs
    public_subnets = var.public_subnets
    private_subnets = var.private_subnets   
}

module "ec2" {
  source = "../../modules/compute"

   project_name = var.project_name
    environment = var.environment
    instance_type = var.instance_type
    key_name = var.key_name
    vpc_id = module.vpc.vpc_id

}