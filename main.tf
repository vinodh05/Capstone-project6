resource "aws_s3_bucket" "my_bucket" {
  bucket = "vin-project6-s3-bucket"

  tags = {
    Name        = "vin-project6"
    Environment = "dev"
  }
}


