variable "vpc_id" {
  description = "ID of the VPC"
  type        = string
}

variable "public_subnet_id" {
  description = "ID of the public subnet"
  type        = string
}

variable "private_subnet_id" {
  description = "ID of the private subnet"
  type        = string
}

variable "web_security_group_id" {
  description = "ID of the web security group"
  type        = string
}

variable "db_security_group_id" {
  description = "ID of the database security group"
  type        = string
}

variable "web_count" {
  description = "Number of web servers"
  type        = number
}

variable "key_name" {
  description = "AWS EC2 key pair name"
  type        = string
}