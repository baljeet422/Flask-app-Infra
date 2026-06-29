# Configure remote state storage for the infrastructure deployment.
terraform {
  backend "s3" {
    bucket  = "REPLACE_WITH_STATE_BUCKET"
    key     = "REPLACE_WITH_STATE_KEY"
    region  = "us-east-1"
    encrypt = true
  }
}
