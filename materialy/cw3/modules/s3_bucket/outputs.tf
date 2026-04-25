output "bucket_id" {
  description = "ID (nazwa) bucketu"
  value       = aws_s3_bucket.this.id
}

output "bucket_arn" {
  description = "ARN bucketu"
  value       = aws_s3_bucket.this.arn
}
