variable "vpc_cidr" {
  description = "CIDR block for the VPC"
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
variable "admin_cidr" {
  description = "Public IP address allowed to SSH into the web servers"
  type        = string
}
variable "web_count" {
  description = "Number of web servers to create"
  type        = number
  default     = 2
}

variable "key_name" {
  description = "Name of the AWS EC2 key pair"
  type        = string
}
variable "aws_region" {
  description = "AWS region in which resources will be created"
  type        = string
  default     = "ap-south-1"
}