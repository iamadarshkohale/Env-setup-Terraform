terraform {
  backend "s3" {
    bucket = "adarsh-tf-remote-backend-unique-bucket"
    key    = "terraform/state/terraform.tfstate"
    region = "us-east-1"
    encrypt = true
  }
}