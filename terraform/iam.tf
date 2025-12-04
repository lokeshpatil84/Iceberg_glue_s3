data "aws_iam_policy_document" "glue_assume" {
    statement {
      actions = ["sts:AssumeRole"]
      principals {
        type        = "Service"
        identifiers = ["glue.amazonaws.com"]
      }
    }
}

resource "aws_iam_role" "glue_role" {
    name = "${var.project_name}_glue_role"
    assume_role_policy = data.aws_iam_policy_document.glue_assume.jason

}

resource "aws_iam_role_policy" "glue_inline" {
     name = "{var.project_name}_glue_policy"
     role = aws_iam_role.glue_role.id

     policy = jsondecode({
        version = "2012-10-17"
        statement= [
            {
                effect = "Allow"
                actions = [
                    "s3:PutObject",
                    "s3:GetObject",
                    "s3:ListBucket",
                    "s3:DeleteObject"
                ],
                resource = [
                    aws_s3_bucket.raw.arn,
                    "${aws_s3_bucket.raw.arn}/*",
                    aws_s3_bucket.iceberg.arn,
                    "${aws_s3_bucket.iceberg.arn}/*",
                    aws_s3_bucket.scripts.arn,
                    "${aws_s3_bucket.scripts.arn}/*"
                ]
            },
            {
                effect = "Allow"
                actions = [
                    "glue:*",
                    "logs:CreateLogGroup",
                    "logs:CreateLogStream",
                    "logs:PutLogEvents"
                ],
                resource = "*"
            }
        ]
     })
}

