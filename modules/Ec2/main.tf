resource "aws_instance" "web" {
  ami                         = var.ami
  instance_type               = var.instance_type
  vpc_security_group_ids      = [var.sg_id]
  subnet_id                   = var.public_subnet_id
  key_name                    = var.keypair-name
  associate_public_ip_address = var.pub_association

  tags = {
    Name = var.pub_ec2_name
  }
}

resource "aws_instance" "private" {
  ami                         = var.ami
  instance_type               = var.instance_type
  vpc_security_group_ids      = [var.sg_id]
  subnet_id                   = var.pvt_sub_id
  key_name                    = var.keypair-name
  associate_public_ip_address = var.pvt_association

  tags = {
    Name = var.pvt_ec2_name
  }
}