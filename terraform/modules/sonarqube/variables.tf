variable "instance_name" {
  description = "EC2 instance name."
  type        = string
}

variable "instance_type" {
  description = "EC2 instance type."
  type        = string
  default     = "t2.medium"
}

variable "ssh_cidr_blocks" {
  description = "CIDRs allowed to SSH."
  type        = list(string)
}

variable "sonar_cidr_blocks" {
  description = "CIDRs allowed to access SonarQube."
  type        = list(string)
}

variable "enable_termination_protection" {
  description = "Enable EC2 termination protection."
  type        = bool
  default     = false
}

variable "tags" {
  description = "Common resource tags."
  type        = map(string)
  default     = {Project = "flask-app-infra"
    ManagedBy = "Terraform"}
}