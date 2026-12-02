resource "aws_s3_bucket" "terraform_state" {
  bucket        = "aws-basics-state-a002" # Must be globally unique
  force_destroy = false                                   # Prevents accidental bucket deletion
}
