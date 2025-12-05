terraform {
  backend "s3" {
    bucket = "venkat-s5-terraform"
    key    = "stage/trarraform.tfstate"
    region = "ap-south-1"
  }
}
