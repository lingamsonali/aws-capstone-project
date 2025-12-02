terraform {
  backend "s3" {
    bucket = "sonali-s3-bucket-29-11"
    key = "CAPSTONE-PROJECT/tertfstateraform."
    region = "us-east-1"
    dynamodb_table = "terraform_locks"
    encrypt = true
    
  }
}