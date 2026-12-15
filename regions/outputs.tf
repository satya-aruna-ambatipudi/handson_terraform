output "instance_id" {
    description = "ID of the deployed EC2 instance"
    value       = aws_instance.web_server.id
}

output "public_ip" {
    description = "Public IP address of the web server"
    value       = aws_instance.web_server.public_ip
}

output "applied_secret_hash" {
    description = "Masked confirmation of the sensitive input"
    value       = sha256(var.db_connection_secret)
    sensitive   = true # Required when referencing a sensitive variable
}
