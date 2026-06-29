module "sonarqube" {
  source = "./modules/sonarqube"

  instance_name     = "sonarqube-server"
  instance_type     = var.instance_type

  ssh_cidr_blocks   = [var.ssh_cidr]
  sonar_cidr_blocks = [var.sonar_cidr]

  tags = {
    Project     = var.project_name
    Environment = var.environment
    Component   = "sonarqube"
  }
}

module "eks" {
  source = "./modules/eks"

  cluster_name = var.cluster_name

  tags = {
    Project     = var.project_name
    Environment = var.environment
    Component   = "eks"
  }

  depends_on = [
    module.sonarqube
  ]
}