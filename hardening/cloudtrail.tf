resource "aws_s3_bucket" "trail_bucket" {
  bucket = "nursing-cloudtrail-logs-unique123"
}

resource "aws_cloudtrail" "main" {
  name                          = "nursing-cloudtrail"
  s3_bucket_name                = aws_s3_bucket.trail_bucket.id
  include_global_service_events = true
}