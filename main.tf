provider "aws"{



region="ap-south-1"



}







resource "aws_s3_bucket" "static_site"{



bucket="vaishnavi-bucket-project2"



tags={



Name="staticwebsitebucket"



}



}







resource "aws_s3_bucket_website_configuration" "website"{



bucket=aws_s3_bucket.static_site.id



index_document{



suffix="index.html"



}



}







resource "aws_s3_bucket_public_access_block" "public_access"{



bucket=aws_s3_bucket.static_site.id



block_public_acls=false



ignore_public_acls=false



block_public_policy=false



restrict_public_buckets=false



}







resource "aws_s3_object" "index_file"{



bucket=aws_s3_bucket.static_site.id



key="index.html"



source="index.html"



content_type="text/html"



}



resource "aws_s3_bucket_policy" "public_policy" {



  bucket = aws_s3_bucket.static_site.id







  depends_on = [aws_s3_bucket_public_access_block.public_access]







  policy = jsonencode({



    Version = "2012-10-17"



    Statement = [{



      Effect    = "Allow"



      Principal = "*"



      Action    = "s3:GetObject"



      Resource  = "${aws_s3_bucket.static_site.arn}/*"



    }]



  })



}
