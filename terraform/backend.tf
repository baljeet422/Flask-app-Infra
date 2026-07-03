# Configure remote state storage for the infrastructure deployment.
terraform {
  backend "s3" {
    bucket  = "terraform-eks-bucket-19"
    key     = "eks/terraform.tfstate"
    region  = "us-east-1"
    encrypt = true
  }
}
