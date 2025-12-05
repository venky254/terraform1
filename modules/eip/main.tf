resource "aws_eip" "lb" {
  tags = {
    Name = var.venkat_eip_name
  }
}