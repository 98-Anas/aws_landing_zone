output "vpc_id" {
  description = "ID of the VPC"
  value       = module.networking.vpc_id
}

output "public_subnet_ids" {
  description = "IDs of the public subnets"
  value       = module.networking.public_subnet_ids
}

output "instance_public_ips" {
  description = "Public IPs of the EC2 instances"
  value       = module.compute.instance_public_ips
}

output "flow_logs_bucket" {
  description = "Name of the flow logs bucket"
  value       = module.logging.flow_logs_bucket
}
