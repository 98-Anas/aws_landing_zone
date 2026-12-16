output "flow_logs_bucket" {
  description = "Name of the flow logs bucket"
  value       = aws_s3_bucket.flow_logs.bucket
}
