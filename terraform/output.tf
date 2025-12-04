output "raw_bucket"{
    value = aws_s3_bucket.raw_file.bucket
}

output  "transform_bucket"{
    value = aws_s3_bucket.transform_file.bucket
}

output "scripts_bucket"{
    value = aws_s3_bucket.scripts.bucket
}

output "glue_database"{
    value = aws_glue_catalog_database.db.name
}

output "glue_role_arn"{
    value = aws_iam_role.glue_role.arn
}