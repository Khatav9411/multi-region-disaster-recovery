terraform {
  backend "s3" {
    bucket         = "multi-region-dr-tfstate-kamlesh9411"
    key            = "ireland/terraform.tfstate"
    region         = "eu-west-1"
    dynamodb_table = "terraform-locks"
    encrypt        = true
  }
}