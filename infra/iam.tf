# Trust policy: allow lambda to assume this role
data "aws_iam_policy_document" "lambda_assume_role" {
  statement {
    effect = "Allow"

    principals {
      type        = "Service"
      identifiers = ["lambda.amazonaws.com"]
    }

    actions = ["sts:AssumeRole"]
  }
}

resource "aws_iam_role" "lambda_execution_role" {
  name               = "${var.project_name}-lambda-execution-${var.env}"
  assume_role_policy = data.aws_iam_policy_document.lambda_assume_role.json
}

# Attach AWS-managed basic execution role (Cloudwatch logs, etc.)
resource "aws_iam_role_policy_attachment" "lambda_basic_execution" {
  role       = aws_iam_role.lambda_execution_role.name
  policy_arn = "arn:aws:iam::aws:policy/service-role/AWSLambdaBasicExecutionRole"
}

# Custom inline policy for S3 access
data "aws_iam_policy_document" "lambda_s3_access" {
  statement {
    sid    = "AllowS3AccessToRawAndProcessedBuckets"
    effect = "Allow"

    actions = [
      "s3:GetObject",
      "s3:PutObject",
      "s3:DeleteObject",
      "s3:ListBucket"
    ]

    resources = [
      aws_s3_bucket.raw_docs.arn,
      "${aws_s3_bucket.raw_docs.arn}/*",
      aws_s3_bucket.processed_chunks.arn,
      "${aws_s3_bucket.processed_chunks.arn}/*"
    ]
  }
}

resource "aws_iam_role_policy" "lambda_s3_policy" {
  name   = "${var.project_name}-lambda-s3-${var.env}"
  role   = aws_iam_role.lambda_execution_role.id
  policy = data.aws_iam_policy_document.lambda_s3_access.json
}
