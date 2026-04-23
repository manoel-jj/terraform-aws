############################################
# LOCALS
############################################

locals {
  name_prefix = "${var.project_name}-${var.environment}"

  common_tags = {
    Project     = var.project_name
    Environment = var.environment
    ManagedBy   = "Terraform"
  }
}

############################################
# S3 BUCKET
############################################

resource "random_string" "bucket_suffix" {
  length  = 6
  upper   = false
  special = false
}

resource "aws_s3_bucket" "frontend" {
  bucket = "${local.name_prefix}-frontend-site-${random_string.bucket_suffix.result}"

  tags = local.common_tags
}

############################################
# S3 WEBSITE CONFIGURATION
############################################

resource "aws_s3_bucket_website_configuration" "frontend" {
  bucket = aws_s3_bucket.frontend.id

  index_document {
    suffix = "index.html"
  }
}

############################################
# PUBLIC ACCESS SETTINGS
############################################

resource "aws_s3_bucket_public_access_block" "frontend" {
  bucket = aws_s3_bucket.frontend.id

  block_public_acls       = false
  block_public_policy     = false
  ignore_public_acls      = false
  restrict_public_buckets = false
}

############################################
# BUCKET POLICY
############################################

resource "aws_s3_bucket_policy" "frontend" {
  bucket = aws_s3_bucket.frontend.id

  depends_on = [aws_s3_bucket_public_access_block.frontend]

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Sid       = "PublicReadGetObject"
        Effect    = "Allow"
        Principal = "*"
        Action    = "s3:GetObject"
        Resource  = "${aws_s3_bucket.frontend.arn}/*"
      }
    ]
  })
}

############################################
# INDEX.HTML GENERATED FROM TEMPLATE
############################################

resource "aws_s3_object" "index" {
  bucket       = aws_s3_bucket.frontend.id
  key          = "index.html"
  content_type = "text/html"

  content = templatefile("${path.module}/index.html.tpl", {
    backend_url = var.backend_url
  })

  etag = md5(templatefile("${path.module}/index.html.tpl", {
    backend_url = var.backend_url
  }))

  tags = local.common_tags
}