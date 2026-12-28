resource "aws_s3_bucket" "s3" {
    bucket = "mayur.com"

    lifecycle {
      prevent_destroy = false 
    }
}

resource "aws_instance" "ec2" {
    ami = "ami-0d8b9c31ac1c908f3"
    instance_type = "t3.micro"
    key_name = "rohit"
    tags = {
        Name = "ec2"
    }
    lifecycle {
      create_before_destroy = true 
    }
}

