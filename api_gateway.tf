# HTTP API
resource "aws_apigatewayv2_api" "customer_api" {
  name          = "customer-inquiry-api"
  protocol_type = "HTTP"
}

# Lambda Integration
resource "aws_apigatewayv2_integration" "lambda_integration" {
  api_id = aws_apigatewayv2_api.customer_api.id

  integration_type       = "AWS_PROXY"
  integration_uri        = aws_lambda_function.customer_inquiry.invoke_arn
  payload_format_version = "2.0"
}

# Routing
resource "aws_apigatewayv2_route" "post_inquiry" {
  api_id    = aws_apigatewayv2_api.customer_api.id
  route_key = "POST /inquiries"

  target = "integrations/${aws_apigatewayv2_integration.lambda_integration.id}"
}

# Staging Environment
resource "aws_apigatewayv2_stage" "dev" {
  api_id      = aws_apigatewayv2_api.customer_api.id
  name        = "$default"
  auto_deploy = true
}

# Permissions
resource "aws_lambda_permission" "allow_api_gateway" {
  statement_id  = "AllowExecutionFromAPIGateway"
  action        = "lambda:InvokeFunction"
  function_name = aws_lambda_function.customer_inquiry.function_name
  principal     = "apigateway.amazonaws.com"
}