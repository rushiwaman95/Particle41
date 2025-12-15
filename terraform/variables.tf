variable "aws_region" {
  description = "The AWS region to deploy to"
  type        = string
  default     = "us-east-1"
}

variable "app_name" {
  description = "Name of the application"
  type        = string
  default     = "my-docker-app"
}

variable "app_environment" {
  description = "Environment (dev, stage, prod)"
  type        = string
  default     = "prod"
}

variable "cidr_block" {
  description = "VPC CIDR Block"
  type        = string
  default     = "10.0.0.0/16"
}

variable "container_image" {
  description = "Docker image to run"
  type        = string
  default     = "rushiwaman95/time-app:latest" # Replace with your image (e.g., repository_url/image:tag)
}

variable "container_port" {
  description = "Port the container listens on"
  type        = number
  default     = 8080
}

variable "container_cpu" {
  description = "Fargate CPU units (1024 = 1 vCPU)"
  type        = number
  default     = 256
}

variable "container_memory" {
  description = "Fargate Memory units (in MiB)"
  type        = number
  default     = 512
}

variable "health_check_path" {
  description = "Path for ALB health checks"
  type        = string
  default     = "/"
}
