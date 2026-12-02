terraform {
  backend "s3" {
    bucket       = "food-delivery-statefile"
    key          = "ecs/ecs-terraform.tfstate"
    region       = "eu-central-1"
    encrypt      = true
    use_lockfile = true #S3 native locking
  }
}
