resource "aws_route_table" "public_rt" {
  vpc_id = var.vpc_id

  route {
    cidr_block = var.public_rt_cidr_block
    gateway_id = var.igw_id
  }

  tags = {
    Name = var.pub_route_table_name
  }
}

resource "aws_route_table_association" "public_association" {
  subnet_id      = var.public_subnet_id
  route_table_id = aws_route_table.public_rt.id
}

resource "aws_route_table" "private_rt" {
  vpc_id = var.vpc_id

  route {
    cidr_block     = var.private_rt_cidr_block
    nat_gateway_id = var.nat_id
  }

  tags = {
    Name = var.pvt_route_table_name
  }
}

resource "aws_route_table_association" "private_association" {
  subnet_id      = var.private_subnet_id
  route_table_id = aws_route_table.private_rt.id
}
