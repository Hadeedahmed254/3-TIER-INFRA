################################
# CREATE PRIVATE S3 BUCKET
################################
resource "aws_s3_bucket" "infra_bucket" {
  bucket = var.bucket_name

  tags = {
    Name        = "Infra Bucket"
    Environment = "Dev"
  }
}

################################
# BLOCK PUBLIC ACCESS
################################
resource "aws_s3_bucket_public_access_block" "private" {
  bucket = aws_s3_bucket.infra_bucket.id

  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}

################################
# UPLOAD nginx.conf.tpl
################################
resource "aws_s3_object" "nginx_conf" {
  bucket = aws_s3_bucket.infra_bucket.bucket
  key    = "nginx.conf"
  source = "assets/nginx.conf"

  etag = filemd5("assets/nginx.conf")
}

################################
# UPLOAD app-tier FILES
################################
resource "aws_s3_object" "app_tier" {
  for_each = fileset("assets/app-tier", "**")

  bucket = aws_s3_bucket.infra_bucket.bucket
  key    = "app-tier/${each.value}"
  source = "assets/app-tier/${each.value}"

  etag = filemd5("assets/app-tier/${each.value}")
}

################################
# UPLOAD web-tier FILES
################################
resource "aws_s3_object" "web_tier" {
  for_each = fileset("assets/web-tier", "**")

  bucket = aws_s3_bucket.infra_bucket.bucket
  key    = "web-tier/${each.value}"
  source = "assets/web-tier/${each.value}"

  etag = filemd5("assets/web-tier/${each.value}")
}

