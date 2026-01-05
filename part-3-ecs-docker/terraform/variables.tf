variable "region" {
  description = "AWS region to deploy resources"
  default     = "ap-south-1"
}

variable "project_name" {
  description = "Project name prefix for AWS resources"
  default     = "flask-express-ecs"
}

variable "flask_ecr_url" {
  description = "Flask Docker image URL in ECR"
}

variable "express_ecr_url" {
  description = "Express Docker image URL in ECR"
}
