output "raw_docs_bucket_name" {
  description = "S3 bucket for raw documents"
  value       = aws_s3_bucket.raw_docs.bucket
}
