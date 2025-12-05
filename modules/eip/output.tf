output "eip_ip_id" {
    description = "this is my elastic ip id"
    value = aws_eip.lb.id
}
