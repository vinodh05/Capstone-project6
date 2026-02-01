resource "aws_s3_bucket" "my_bucket" {
  bucket = "vin-project6-s3-bucket"

  tags = {
    Name        = "vin-project6"
    Environment = "dev"
  }
}

resource "aws_s3_bucket_versioning" "versioning" {
  bucket = aws_s3_bucket.my_bucket.id
  versioning_configuration {
    status = "Enabled"
  }
}

output "bucket_name" {
  value = aws_s3_bucket.my_bucket.bucket
}
