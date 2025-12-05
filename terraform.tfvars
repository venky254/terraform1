

vpc_cidr_block           = "10.0.0.0/16"
instance_tenancy         = "default"
vpc_name                 = "venkey-vpc"

pub_cidr_block           = "10.0.1.0/24"
pub_sub_Name             = "public subnet"

pvt_cidr_block           = "10.0.2.0/24"
pvt_sub_Name             = "private subnet venkey"

aws_internet_gateway_name = "venkey-igw"

pub_rout_table_name      = "public-rt"
public_rt_cidr_block     = "0.0.0.0/0"

pvt_rout_table_name      = "private-rt"
private_rt_cidr_block    = "0.0.0.0/0"

venkat_eip_name          = "venkat-eip"
nat_name                 = "venkat-nat"

sg_name                  = "venkey-sg"

venkat_key_pair_name     = "venkey-key"

public_key               = "ssh-rsa AAAAB3NzaC1yc2EAAAADAQABAAACAQK0yB5Ge3F7TtNWGGjBfgwY356eWcnqH0fz6eiYknM/QtWwvgZOxbbHEGK123Z/PUN2syr1XluNmhdSpgdycyEBYIuP94Nzr92jqV5yGG2eICbzM8yEU9KJrH4QTWe3esTs11sPys/qvXR8TtDocVMmKGna6WZWpNcQxSiKUY/Z0UW8U7eRr+MvFtsNL6iqXENUtF/t1bPvcf+1Ys7f6+8d2UffTNla1t5g8QiOP7MPqQ6mLB1mVrITesW8feBFYLvmIpl/t4bXz30rFFk2OYNhmzg9zaXS2BlieIBdiT2WUXXQQkq/63089XWn5zKitxmUNw40VKb3lNCLdUTil3xQ+As5sh8/GzboaEWpawRCUoOGUw1JCL8CZT3VecF+4BtIwuOty3fqdHValSc2oZFk4rtVHuxg00mlxbtAxWlIeXiG1f58jq3lFhrQ8FCKv/oJu6aTrxbrSsY+TrmFAawD+FhjOX4N4irbKd7qvrQ4oEsOIPWtn7MKRVR96h67wtMgq3jCZZK/o0aHIIjsywgPnxsrrW8okPlEAw3Zi9fyW+zhOPTM44m5BTk0S5bI4V0vUSgRHgWtKsQR53qgm3pdDkmliu1ABeCmbhy3TJFkiB6E+9XvVR8n+tDN93qEemdQLE8xgcyAmB67ou81b36x0+t/5ce4VPf+F25qDEX4fw== admin@venkey"

ami = "ami-02b8269d5e85954ef"

instance_type = "t3.micro"

pub_association = true

pvt_association = false

pub_ec2_name = "venkey-pub"

pvt_ec2_name = "venkey-pvt"