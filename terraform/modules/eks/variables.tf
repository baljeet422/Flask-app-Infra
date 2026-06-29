variable "cluster_name" {
  type        = string
  description = "EKS Cluster Name"
}

variable "vpc_cidr" {
  type        = string
  default     = "172.20.0.0/16"
}

variable "public_subnet_cidrs" {
  type = list(string)

  default = [
    "172.20.1.0/24",
    "172.20.2.0/24",
    "172.20.3.0/24"
  ]
}
variable "private_subnet_cidrs" {
  type = list(string)

  default = [
    "172.20.4.0/24",
    "172.20.5.0/24",
    "172.20.6.0/24"
  ]
}

variable "node_instance_type" {
  type    = string
  default = "t3.small"
}

variable "desired_size" {
  type    = number
  default = 2
}

variable "min_size" {
  type    = number
  default = 1
}

variable "max_size" {
  type    = number
  default = 3
}

variable "tags" {
  type    = map(string)
  default = { 
    Project = "flask-app-infra"
    ManagedBy = "Terraform"}
}