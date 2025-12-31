output "instance_id" {
  description = "ID of the EC2 instance"
  value       = aws_instance.web_server[*].id
}

output "instance_public_ip" {
  description = "Public IP of the EC2 instance"
  value       = aws_instance.web_server[*].public_ip
}

output "instance_public_dns" {
  description = "Public DNS of the EC2 instance"
  value       = aws_instance.web_server[*].public_dns
}

output "web_url" {
  description = "URL to access the web server"
  value       = [ for ip in aws_instance.web_server[*].public_ip : "http://${ip}" ]
}