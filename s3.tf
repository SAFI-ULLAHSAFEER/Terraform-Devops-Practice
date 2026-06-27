resource "aws_s3_bucket" "remote_s3" {
  bucket = "safi-remote-state-bucket-2026"

  tags = {
    Name = "safi-remote-state-bucket-2026"
  }
}