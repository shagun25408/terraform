output "web_instance_ids" {
  description = "IDs of the web instances"
  value       = aws_instance.web[*].id
}

output "web_public_ips" {
  description = "Public IP addresses of the web instances"
  value       = aws_instance.web[*].public_ip
}

output "db_instance_id" {
  description = "ID of the database instance"
  value       = aws_instance.db.id
}

output "db_private_ip" {
  description = "Private IP address of the database instance"
  value       = aws_instance.db.private_ip
}