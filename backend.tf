
terraform {
  backend "s3" {
    bucket       = "project03-tfstate-359850485215-ap-south-1"
    key          = "project-03/terraform.tfstate"
    region       = "ap-south-1"
    encrypt      = true
    use_lockfile = true
  }
}
