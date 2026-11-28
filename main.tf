resource "aws_s3_bucket" "mit" {
    bucket_prefix = "tf-renamed-"
    force_destroy = true  
    tags = { Owner = "mit" }

}

resource "aws_s3_object" "hello"{
    bucket = aws_s3_bucket.mit.id
    key = "hello.txt"
    content = "hello world"
}

resource "aws_s3_bucket_versioning" "hello"{
    bucket = aws_s3_bucket.mit.id

    versioning_configuration {
        status = "Enabled"
    }
}