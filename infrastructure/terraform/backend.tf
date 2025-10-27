terraform {
  backend "s3" {
    bucket       = "jamiekelly-terraform-state"
    key          = "woodpecker-poc/terraform.tfstate"
    region       = "eu-west-2"
    encrypt      = true
    use_lockfile = true
  }
}
