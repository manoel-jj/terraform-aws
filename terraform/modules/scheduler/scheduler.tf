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
# ARCHIVE LAMBDA SOURCE
############################################

data "archive_file" "lambda_zip" {
  type        = "zip"
  source_file = "${abspath(path.module)}/lambda_function.py"
  output_path = "${abspath(path.module)}/lambda_function.zip"
}

############################################
# IAM ROLE FOR LAMBDA
############################################

resource "aws_iam_role" "lambda_role" {
  name = "${local.name_prefix}-scheduler-lambda-role"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Action = "sts:AssumeRole"
        Effect = "Allow"
        Principal = {
          Service = "lambda.amazonaws.com"
        }
      }
    ]
  })

  tags = local.common_tags
}

############################################
# IAM POLICY FOR S3 + LOGS
############################################

resource "aws_iam_policy" "lambda_policy" {
  name = "${local.name_prefix}-scheduler-lambda-policy"

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Effect = "Allow"
        Action = [
          "s3:PutObject"
        ]
        Resource = "${var.bucket_arn}/*"
      },
      {
        Effect = "Allow"
        Action = [
          "logs:CreateLogGroup",
          "logs:CreateLogStream",
          "logs:PutLogEvents"
        ]
        Resource = "*"
      }
    ]
  })

  tags = local.common_tags
}

resource "aws_iam_role_policy_attachment" "lambda_policy_attachment" {
  role       = aws_iam_role.lambda_role.name
  policy_arn = aws_iam_policy.lambda_policy.arn
}

############################################
# CLOUDWATCH LOG GROUP
############################################

resource "aws_cloudwatch_log_group" "lambda" {
  name              = "/aws/lambda/${local.name_prefix}-scheduler"
  retention_in_days = 7

  tags = local.common_tags
}

############################################
# LAMBDA FUNCTION
############################################

resource "aws_lambda_function" "scheduler" {
  function_name = "${local.name_prefix}-scheduler"
  role          = aws_iam_role.lambda_role.arn
  handler       = "lambda_function.lambda_handler"
  runtime       = "python3.12"
  timeout       = 10

  filename         = data.archive_file.lambda_zip.output_path
  source_code_hash = data.archive_file.lambda_zip.output_base64sha256

  environment {
    variables = {
      BUCKET_NAME = var.bucket_name
    }
  }

  depends_on = [
    aws_cloudwatch_log_group.lambda
  ]

  tags = local.common_tags
}

############################################
# EVENTBRIDGE RULE
############################################

resource "aws_cloudwatch_event_rule" "daily_schedule" {
  name                = "${local.name_prefix}-daily-10am"
  description         = "Runs the scheduler Lambda every day at 10:00 UTC"
  schedule_expression = var.schedule_expression

  tags = local.common_tags
}

resource "aws_cloudwatch_event_target" "lambda_target" {
  rule      = aws_cloudwatch_event_rule.daily_schedule.name
  target_id = "${local.name_prefix}-lambda-target"
  arn       = aws_lambda_function.scheduler.arn
}

############################################
# ALLOW EVENTBRIDGE TO INVOKE LAMBDA
############################################

resource "aws_lambda_permission" "allow_eventbridge" {
  statement_id  = "AllowExecutionFromEventBridge"
  action        = "lambda:InvokeFunction"
  function_name = aws_lambda_function.scheduler.function_name
  principal     = "events.amazonaws.com"
  source_arn    = aws_cloudwatch_event_rule.daily_schedule.arn
}