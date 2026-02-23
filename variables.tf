variable "aws_region" {
  description = "AWS region"
  type        = string
  default     = "us-east-1"
}

variable "vpc_cidr" {
  description = "CIDR Block for VPC"
  type        = string
  default     = "10.0.0.0/16"
}

variable "public_subnet_1_cidr" {
  description = "Public Subnet 1 CIDR block"
  type        = string
  default     = "10.0.0.0/24"
}

variable "public_subnet_2_cidr" {
  description = "Public Subnet 2 CIDR block"
  type        = string
  default     = "10.0.1.0/24"
}

variable "app_subnet_1_cidr" {
  description = "App Subnet 1 CIDR block"
  type        = string
  default     = "10.0.2.0/24"
}

variable "app_subnet_2_cidr" {
  description = "App Subnet 2 CIDR block"
  type        = string
  default     = "10.0.3.0/24"
}

variable "database_subnet_1_cidr" {
  description = "Database Subnet 1 CIDR block"
  type        = string
  default     = "10.0.4.0/24"
}

variable "database_subnet_2_cidr" {
  description = "Database Subnet 2 CIDR block"
  type        = string
  default     = "10.0.5.0/24"
}

variable "common_tags" {
  description = "Common tags to apply to all resources"
  type        = map(string)
  default = {
    Environment = "Lab"
    Project     = "Lab7"
  }
}
