resource "aws_s3_bucket" "tf_state_bucket" {
  bucket = "adarsh-tf-remote-backend-unique-bucket"
}

resource "aws_s3_bucket_versioning" "versioning" {
  bucket = aws_s3_bucket.tf_state_bucket.id

  versioning_configuration {
    status = "Enabled"
  }
}
