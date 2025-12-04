resource "aws_s3_bucket" "raw_file" {
     bucket = "${var.s3_bucket}-raw"
    
}

resource "aws_s3_bucket" "transform_file" {
     bucket= "${var.s3_bucket}-transform"
     
}

resource "aws_s3_bucket" "scripts" {
     bucket = "${var.s3_bucket}-scripts"
}

#glue DB

resource "aws_glue_catalog_database" "db" {
  name = "${var.project_name}_db"
}

