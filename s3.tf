provider "aws" {
  region  = "ap-southeast-2"
  profile = "Shubham"
}

resource "aws_s3_bucket" "test" {
  bucket = "my-unique123test-bucket"
  force_destroy =true
}

resource "aws_s3_bucket_versioning" "test"{
bucket= aws_s3_bucket.test.id

  versioning_configuration {
    status = "Enabled"
  }
}
resource "aws_s3_bucket_server_side_encryption_configuration" "test"{
  bucket=aws_s3_bucket.test.id
  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm = "AES256"
    }
  }
}
  