terraform {
  required_providers {
    aws = {
      source = "hashicorp/aws"
      version = "6.19.0"
    }
  }
}

provider "aws" {}

variable "subnet_cidr_block" {
    description = "subnet cidr block"
}

variable "vpc_cidr_block" {
    description = "vpc cidr block"
}

variable "environment" {
    description = "deployment environmet"
}
variable avail_zone{}

resource "aws_vpc" "development_vpc" {
    cidr_block = var.vpc_cidr_block
    tags = {
        Name: var.environment
        vpc_env: "dev"
    }
}

resource "aws_subnet" "dev_subnet_1" {
    vpc_id = aws_vpc.development_vpc.id 
    cidr_block = var.subnet_cidr_block
    availability_zone = var.avail_zone
    tags = {
        Name: "subnet-1-dev"
    }    
}

# data "aws_vpc" "existing_vpc" {
#     default = true
# }

# resource "aws_subnet" "dev-subnet-2" {
#     vpc_id = data.aws_vpc.existing_vpc.id
#     cidr_block = "172.31.48.0/20"
#     availability_zone = "ca-central-1a"
#     tags = {
#         Name: "subnet-2-default"
#     }
# }

output "dev-vpc-id" {
    value = aws_vpc.development_vpc.id
}

output "dev-subnet-id" {
    value = aws_subnet.dev_subnet_1.id
}
