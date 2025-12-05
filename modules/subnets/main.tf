# call to vpc module 

resource "aws_subnet" "public" {
  vpc_id                  = var.vpc_id
  cidr_block              = var.pub_cidr_block

  tags = {
    Name = var.pub_sub_Name
  }
}

resource "aws_subnet" "private" {
  vpc_id     = var.vpc_id
  cidr_block = var.pvt_cidr_block

  tags = {
    Name = var.pvt_sub_Name
  }
}


