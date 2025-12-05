output "pub_ec2_id" {
    description = "this is pub ec2"
    value = aws_instance.web.id
}


output "pvt_ec2_name"{
    description = "this is  my pvt ec2"
    value = aws_instance.private.id
}