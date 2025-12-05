resource "aws_key_pair" "venkat" {
  key_name   = var.venkat_key_pair_name
  public_key = var.public_key
}

