resource "aws_s3_bucket" "mit"{
    bucket_prefix = "posh-study-"
    force_destroy = true   
}

resource "aws_s3_object" "hello"{
    bucket = aws_s3_bucket.mit.id
    key = "hello.txt"
    content = "hello world"
}
