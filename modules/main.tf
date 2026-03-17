provider "aws" {
  region = "ap-south-1"
}

module "vpc" {
  source = "./modules/vpc"

  vpc_cidr = "10.0.0.0/16"

  public_subnet_cidrs  = ["10.0.1.0/24", "10.0.2.0/24"]
  private_subnet_cidrs = ["10.0.3.0/24", "10.0.4.0/24"]

  azs = ["ap-south-1a", "ap-south-1b"]
}

# Security Groups (root level is OK)
resource "aws_security_group" "web_sg" {
  vpc_id = module.vpc.vpc_id

  ingress {
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"] 
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}

resource "aws_security_group" "app_sg" {
  vpc_id = module.vpc.vpc_id

  ingress {
    from_port       = 22
    to_port         = 22
    protocol        = "tcp"
    security_groups = [aws_security_group.web_sg.id]
  }
  ingress {
  from_port       = 80
  to_port         = 80
  protocol        = "tcp"
  security_groups = [aws_security_group.web_sg.id]
}
  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}

resource "aws_security_group" "db_sg" {
  vpc_id = module.vpc.vpc_id

  ingress {
    from_port       = 3306
    to_port         = 3306
    protocol        = "tcp"
    security_groups = [aws_security_group.app_sg.id]
  }
}

# EC2 MODULE USAGE
module "ansible" {
  source    = "./modules/ec2"
  subnet_id = module.vpc.public_subnet_ids[0]
  sg_id     = aws_security_group.web_sg.id
  key_name  = var.key_name
  name      = "ansible-node"
}
module "web" {
  source    = "./modules/ec2"
  subnet_id =  module.vpc.public_subnet_ids[0]
  sg_id     = aws_security_group.web_sg.id
  key_name  = var.key_name
  name      = "web-server"
}

module "app" {
  source    = "./modules/ec2"
  subnet_id =  module.vpc.private_subnet_ids[0]
  sg_id     = aws_security_group.app_sg.id
  key_name  = var.key_name
  name      = "app-server"
}

# RDS MODULE
module "rds" {
  source     = "./modules/rds"
  subnet_ids = module.vpc.private_subnet_ids
  sg_id      = aws_security_group.db_sg.id
}