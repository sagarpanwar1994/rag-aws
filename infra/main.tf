provider "aws" {
  region  = var.aws_region
  profile = var.aws_profile
}

# ---- S3 bucket for raw documents ----
resource "aws_s3_bucket" "raw_docs" {
  bucket = "${var.project_name}-raw-docs-${var.env}"

  # for learning only - lets terraform delete non-empty bucket
  force_destroy = true
}

# ---- S3 bucket for processed / chunked documents ----
resource "aws_s3_bucket" "processed_chunks" {
  bucket = "${var.project_name}-processed-chunks-${var.env}"

  force_destroy = true
}

resource "aws_s3_bucket_versioning" "processed_chunks_versioning" {
  bucket = aws_s3_bucket.processed_chunks.id

  versioning_configuration {
    status = "Enabled"
  }
}

# Option but nice: enable versioning
resource "aws_s3_bucket_versioning" "raw_docs_versioning" {
  bucket = aws_s3_bucket.raw_docs.id

  versioning_configuration {
    status = "Enabled"
  }
}
