module "network" {
  source      = "./modules/network"
  project_name = var.project_name
  aws_region   = var.aws_region
}

module "compute" {
  source          = "./modules/compute"
  project_name    = var.project_name
  subnet_id       = module.network.public_subnet_id
  vpc_id          = module.network.vpc_id
  instance_type   = var.instance_type
  allowed_ssh_cidr = var.allowed_ssh_cidr
}

resource "aws_s3_bucket" "logs_bucket" {
  bucket = "${var.project_name}-logs-${random_string.suffix.id}"

  tags = {
    Name        = "${var.project_name}-logs"
    Environment = "dev"
  }
}

resource "random_string" "suffix" {
  length  = 6
  special = false
  upper   = false
}