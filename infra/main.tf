# Faulty on purpose, never applied: there is no account behind it.
resource "aws_s3_bucket" "reports" {
  bucket = "onegrc-lab-scan-target-invented"
  acl    = "public-read"
}

resource "aws_security_group" "open" {
  name = "lab-open"

  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }
}
