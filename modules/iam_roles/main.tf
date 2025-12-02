resource "aws_iam_role" "ec2_app_role" {
    name = "ec2_app_role"

  assume_role_policy = jsonencode({
    Version = "2012-10-17",
    Statement = [{
      Effect = "Allow",
      Principal = {
        Service = "ec2.amazonaws.com"
      },
      Action = "sts:AssumeRole"
    }]
  })
}
  
resource "aws_iam_policy" "s3_access" {
  name = "ec2_s3_access_policy"

  policy = jsonencode({
    Version = "2012-10-17",
    Statement = [{
      Effect   = "Allow",
      Action   = ["s3:GetObject", "s3:PutObject", "s3:ListBucket"],
      Resource = [
        "arn:aws:s3:::sonali-maven0212",
        "arn:aws:s3:::sonali-maven0212/*"
      ]
    }]
  })
}

resource "aws_iam_role_policy_attachment" "attach_s3" {
  role       = aws_iam_role.ec2_app_role.name
  policy_arn = aws_iam_policy.s3_access.arn
}

resource "aws_iam_instance_profile" "ec2_app_profile" {
  name = "ec2_app_profile"
  role = aws_iam_role.ec2_app_role.name
}