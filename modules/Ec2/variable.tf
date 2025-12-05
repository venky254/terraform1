variable "ami" {}
variable "instance_type" {}
variable "public_subnet_id" {}
variable "sg_id" {
    type = string
}
variable "keypair-name" {}
variable "pub_ec2_name" {}
variable "pvt_sub_id" {}
variable "pub_association" {}
variable "pvt_association" {}
variable "pvt_ec2_name" {}