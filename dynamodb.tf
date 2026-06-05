# DynamoDB Table to store customer inquiries
resource "aws_dynamodb_table" "customer_inquiries" {
  name         = "customer-inquiries"
  billing_mode = "PAY_PER_REQUEST"
  hash_key     = "inquiryId"

  attribute {
    name = "inquiryId"
    type = "S"
  }
}