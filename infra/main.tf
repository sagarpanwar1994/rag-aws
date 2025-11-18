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

# Option but nice: enable versioning
resource "aws_s3_bucket_versioning" "raw_docs_versioning" {
  bucket = aws_s3_bucket.raw_docs.id

  versioning_configuration {
    status = "Enabled"
  }
}
