variable "aws_region" {
  description = "AWS region for all resources."
  type        = string
  default     = "us-east-1"
}

variable "project_name" {
  description = "Project name used for resource tagging."
  type        = string
  default     = "flask-app-infra"
}

variable "environment" {
  description = "Deployment environment."
  type        = string
  default     = "production"
}

variable "ssh_cidr" {
  description = "CIDR block allowed to access SonarQube over SSH."
  type        = string
  default     = "0.0.0.0/0"
}

variable "sonar_cidr" {
  description = "CIDR block allowed to access SonarQube on port 9000."
  type        = string
  default     = "0.0.0.0/0"
}

variable "cluster_name" {
  description = "Name of the Amazon EKS cluster."
  type        = string
  default     = "flask-eks-cluster"
}
variable "instance_type" {
  default = "t2.medium"
}
