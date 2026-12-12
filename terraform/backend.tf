terraform {
  backend "s3" {
    bucket       = "starttech-terraform-state-685394895262-eu-north-1"
    key          = "starttech/terraform.tfstate"
    region       = "eu-north-1"
    encrypt      = true
    use_lockfile = true
  }
}
