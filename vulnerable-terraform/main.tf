provider "aws" {
  region = "us-east-1"
}

# Public S3 bucket (misconfiguration)

resource "aws_s3_bucket" "bad_bucket" {
  bucket = "my-insecure-demo-bucket-12345"
}

resource "aws_s3_bucket_public_access_block" "bad_access" {
  bucket = aws_s3_bucket.bad_bucket.id

  block_public_acls   = false
  block_public_policy = false
  ignore_public_acls  = false
  restrict_public_buckets = false
}

# Open security group

resource "aws_security_group" "bad_sg" {
  name = "bad-security-group"

  ingress {
    description = "SSH open to world"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }
}
