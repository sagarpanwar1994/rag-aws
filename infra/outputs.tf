output "raw_docs_bucket_name" {
  description = "S3 bucket for raw documents"
  value       = aws_s3_bucket.raw_docs.bucket
}

output "processed_chunks_bucket_name" {
  description = "S3 bucket for processed / chunked documents"
  value       = aws_s3_bucket.processed_chunks.bucket
}

output "lambda_execution_role_arn" {
  description = "IAM role ARN for Lambda functions"
  value       = aws_iam_role.lambda_execution_role.arn
}
