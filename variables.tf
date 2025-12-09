variable "aws_region" {
  description = "AWS region to deploy into"
  type        = string
  default     = "ap-south-1"
}

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
  default     = "t2.micro"
}

variable "ami_id" {
  description = "AMI ID for the EC2 instance"
  type        = string
  # Example Amazon Linux 2 AMI (this may vary by region)
  default     = "ami-06b72b3b2a773be2b"
}

variable "key_name" {
  description = "Name of an existing EC2 Key Pair (for SSH access)"
  type        = string
  default     = "demo-key"
}
