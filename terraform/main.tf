############################################
# LOCALS
############################################

locals {
  name_prefix = "${var.project_name}-${var.environment}"

  common_tags = {
    Project     = var.project_name
    Environment = var.environment
    ManagedBy   = "Terraform"
  }
}

############################################
# NETWORKING
############################################

resource "aws_vpc" "main" {
  cidr_block           = "10.0.0.0/16"
  enable_dns_hostnames = true
  enable_dns_support   = true

  tags = merge(local.common_tags, {
    Name = "${local.name_prefix}-vpc"
  })
}

resource "aws_internet_gateway" "main" {
  vpc_id = aws_vpc.main.id

  tags = merge(local.common_tags, {
    Name = "${local.name_prefix}-igw"
  })
}

resource "aws_subnet" "public_a" {
  vpc_id                  = aws_vpc.main.id
  cidr_block              = "10.0.1.0/24"
  availability_zone       = "${var.aws_region}a"
  map_public_ip_on_launch = true

  tags = merge(local.common_tags, {
    Name = "${local.name_prefix}-public-a"
  })
}

resource "aws_subnet" "public_b" {
  vpc_id                  = aws_vpc.main.id
  cidr_block              = "10.0.2.0/24"
  availability_zone       = "${var.aws_region}b"
  map_public_ip_on_launch = true

  tags = merge(local.common_tags, {
    Name = "${local.name_prefix}-public-b"
  })
}

resource "aws_route_table" "public" {
  vpc_id = aws_vpc.main.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.main.id
  }

  tags = merge(local.common_tags, {
    Name = "${local.name_prefix}-public-rt"
  })
}

resource "aws_route_table_association" "public_a" {
  subnet_id      = aws_subnet.public_a.id
  route_table_id = aws_route_table.public.id
}

resource "aws_route_table_association" "public_b" {
  subnet_id      = aws_subnet.public_b.id
  route_table_id = aws_route_table.public.id
}

############################################
# BACKEND
############################################

module "backend" {
  source = "./modules/backend"

  aws_region   = var.aws_region
  project_name = var.project_name
  environment  = var.environment
  vpc_id       = aws_vpc.main.id
  public_subnet_ids = [
    aws_subnet.public_a.id,
    aws_subnet.public_b.id
  ]

  container_image   = var.backend_container_image
  container_port    = var.backend_container_port
  desired_count     = var.backend_desired_count
  cpu               = var.backend_cpu
  memory            = var.backend_memory
  health_check_path = var.backend_health_check_path
  alb_ingress_cidrs = ["0.0.0.0/0"]

  create_ecr = false
}

############################################
# FRONTEND
############################################

module "frontend" {
  source       = "./modules/frontend"
  project_name = var.project_name
  environment  = var.environment
  backend_url  = module.backend.backend_url

}

############################################
# SCHEDULER
############################################

module "scheduler" {
  source = "./modules/scheduler"

  aws_region   = var.aws_region
  project_name = var.project_name
  environment  = var.environment

  bucket_name = module.frontend.frontend_bucket_name
  bucket_arn  = module.frontend.frontend_bucket_arn
}