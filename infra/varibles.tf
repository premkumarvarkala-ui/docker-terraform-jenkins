
variable "aws_region" {
  description = "AWS region"
  type        = string
  default     = "us-east-1"
}

variable "instance_id" {
  description = "Existing EC2 instance ID"
  type        = string
  default     = "i-0c1bbac1babb1097b"
}

variable "ssh_user" {
  description = "SSH username"
  type        = string
  default     = "ec2-user"
}

variable "ssh_private_key_path" {
  description = "Path to SSH private key"
  type        = string
  sensitive   = true
}
