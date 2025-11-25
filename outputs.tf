output "vpc_id" {
  value       = module.network.vpc_id
  description = "ID of the VPC"
}

output "public_subnet_id" {
  value       = module.network.public_subnet_id
  description = "ID of the public subnet"
}

output "web_server_public_ip" {
  value       = module.compute.instance_public_ip
  description = "Public IP of web server"
}

output "web_server_url" {
  value       = "http://${module.compute.instance_public_ip}"
  description = "URL for web server"
}

output "logs_bucket_name" {
  value       = aws_s3_bucket.logs_bucket.bucket
  description = "Logs S3 bucket name"
}