output "pub_route_table_ids" {
    description = "this my route id"
    value = aws_route_table.public_rt.id

}
  
output "pvt_route_table_ids" {
    description = "this is pvt route table"
    value =aws_route_table.private_rt.id
}
