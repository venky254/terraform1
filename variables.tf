#vpc variables

variable "vpc_cidr_block" {
    description = "vpc cidr block"
    type = string
}

variable "instance_tenancy" {
    description = "vpc tenancy"
    type = string
}

variable "vpc_name" {
    description = "vpc tag name"
    type = string
}

# public subnet variables

variable "pub_cidr_block" {
   description ="cidr block for public subnet"
   type=string 
}

variable "pub_sub_Name"{
    description =" public subnet name"
    type = string 
}
 
#private subnet variables

variable "pvt_cidr_block"{
    description ="cidr block for private subnet"
    type = string
}

variable "pvt_sub_Name"{
    description = "private subnet name"
    type = string
}

# public rout_table

variable "pub_rout_table_name"{
    description = "private rout table"
    type = string

}

variable "public_rt_cidr_block" {
    description = "this is public rt cidr block"
    type = string
}

#private rout table

variable "pvt_rout_table_name"{
    description="pvt_sub_Name"  
    type=string
}

variable "private_rt_cidr_block"{
    description = "this is my private cidr block"
    type = string
}



# internet gateway variable
variable "aws_internet_gateway_name"{
    description = "pvt sub Name"
    type = string
}



# variable of security groups 

variable "sg_name"{
    description = "pub sub name"
    type = string
}

# eip variable
variable "venkat_eip_name"{
    description = "venkat-venkat"
    type = string
}

#nat gate way variable
variable "nat_name"{
    description = "nat-gate-ls"
    type = string
}

#key aws_key_pair
variable "venkat_key_pair_name"{
    description = "david_bro_ls"
    type = string
}

variable "public_key" {}

# ec2 variables  

variable "ami" {}
variable "instance_type" {}
variable "pub_ec2_name" {}
variable "pub_association" {}
variable "pvt_association" {}
variable "pvt_ec2_name" {}