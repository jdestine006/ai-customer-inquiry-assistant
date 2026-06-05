resource "aws_lambda_function" "customer_inquiry" {
  function_name = "customer-inquiry-assistant"

  filename         = "lambda.zip"
  source_code_hash = filebase64sha256("lambda.zip")

  role    = aws_iam_role.lambda_role.arn
  handler = "lambda_function.lambda_handler"
  runtime = "python3.12"

  environment {
    variables = {
      TABLE_NAME = aws_dynamodb_table.customer_inquiries.name
      MODEL_ID   = "amazon.nova-lite-v1:0"
    }
  }
}