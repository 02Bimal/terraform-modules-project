resource "aws_vpc" "vpc_rn" {
  cidr_block = var.cidr_block


  tags = {
    Name = "Terraform VPC"
  }
}

resource "aws_subnet" "public" {
  vpc_id            = aws_vpc.vpc_rn.id
  cidr_block        = var.subnet_cidr
  availability_zone = var.availability_zone

  tags = {
    Name = "Terraform_public_subnet"
  }
}
