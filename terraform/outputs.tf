output "sonarqube_public_ip" {
  description = "Public IP address of the SonarQube instance."
  value       = module.sonarqube.public_ip
}

output "sonarqube_public_dns" {
  description = "Public DNS name of the SonarQube instance."
  value       = module.sonarqube.public_dns
}

output "eks_cluster_endpoint" {
  description = "API endpoint for the EKS cluster."
  value       = module.eks.cluster_endpoint
}

output "eks_cluster_name" {
  description = "Name of the EKS cluster."
  value       = module.eks.cluster_name
}

output "eks_cluster_arn" {
  description = "ARN of the EKS cluster."
  value       = module.eks.cluster_arn
}
output "eks_vpc_id" {
  value = module.eks.vpc_id
}

output "eks_public_subnets" {
  value = module.eks.public_subnets
}