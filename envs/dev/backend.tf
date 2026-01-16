terraform {
  backend "s3" {
    bucket         = "terraform-state-file-ap-southeast-2"
    key            = "terraform.tfstate"
    region         = "ap-southeast-2"
    dynamodb_table = "terraform-locks3"
    encrypt        = true
  }
}
