output "vpc_id" {
  description = "ID of the VPC"
  value       = module.network.vpc_id
}

output "public_subnet_id" {
  description = "ID of the public subnet"
  value       = module.network.public_subnet_id
}

output "private_subnet_id" {
  description = "ID of the private subnet"
  value       = module.network.private_subnet_id
}

output "web_security_group_id" {
  description = "ID of the web security group"
  value       = module.network.web_security_group_id
}

output "db_security_group_id" {
  description = "ID of the database security group"
  value       = module.network.db_security_group_id
}

output "web_instance_ids" {
  description = "IDs of the web instances"
  value       = module.compute.web_instance_ids
}

output "web_public_ips" {
  description = "Public IPs of the web instances"
  value       = module.compute.web_public_ips
}

output "db_instance_id" {
  description = "ID of the database instance"
  value       = module.compute.db_instance_id
}

output "db_private_ip" {
  description = "Private IP of the database instance"
  value       = module.compute.db_private_ip
}