variable "aws_region" {
  description = "AWS region for FlightOps"
  type        = string
  default     = "eu-north-1"
}

variable "project_name" {
  description = "Name of the FlightOps project"
  type        = string
  default     = "flightops"
}

variable "vpc_cidr" {
  description = "CIDR block for the FlightOps VPC"
  type        = string
  default     = "10.0.0.0/16"
}

variable "public_subnet_cidr" {
  description = "CIDR block for the public subnet"
  type        = string
  default     = "10.0.1.0/24"
}

variable "private_subnet_cidr" {
  description = "CIDR block for the private subnet"
  type        = string
  default     = "10.0.2.0/24"
}

variable "availability_zone" {
  description = "Availability Zone for the initial network"
  type        = string
  default     = "eu-north-1a"
}
