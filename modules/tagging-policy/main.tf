variable "required_tags" {
  type    = list(string)
  default = ["Owner", "Environment", "CostCenter"]
}

# AWS Config managed rule REQUIRED_TAGS supports up to six tag keys,
# passed as tag1Key..tag6Key in the input parameters.
resource "aws_config_config_rule" "required_tags" {
  name = "required-tags"

  source {
    owner             = "AWS"
    source_identifier = "REQUIRED_TAGS"
  }

  input_parameters = jsonencode({
    for i, tag in var.required_tags : "tag${i + 1}Key" => tag
  })
}
