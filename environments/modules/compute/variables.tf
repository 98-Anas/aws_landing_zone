variable "aws_region" {
  description = "AWS region for compute resources"
  type        = string
}

variable "vpc_id" {
  description = "VPC ID where resources will be created"
  type        = string
}

variable "public_subnet_ids" {
  description = "List of public subnet IDs"
  type        = list(string)
}

variable "environment" {
  description = "Environment name"
  type        = string
}

variable "instance_count" {
  description = "Number of instances to launch"
  type        = number
  default     = 1
}

variable "ssh_cidr_blocks" {
  description = "CIDR ranges allowed to reach SSH (port 22). Empty means SSH is closed."
  type        = list(string)
  default     = []

  validation {
    condition     = !contains(var.ssh_cidr_blocks, "0.0.0.0/0") && !contains(var.ssh_cidr_blocks, "::/0")
    error_message = "Opening SSH to the whole internet is not allowed; use a narrower range such as your IP/32."
  }
}
