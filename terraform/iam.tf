################################
# IAM ROLE FOR EC2
################################
resource "aws_iam_role" "infra_role" {
  name        = "infra-role-254-hadeed"
  description = "its for practice"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Effect = "Allow"
      Principal = {
        Service = "ec2.amazonaws.com"
      }
      Action = "sts:AssumeRole"
    }]
  })
}

################################
# ATTACH S3 READONLY POLICY
################################
resource "aws_iam_role_policy_attachment" "s3_readonly_attach" {
  role       = aws_iam_role.infra_role.name
  policy_arn = "arn:aws:iam::aws:policy/AmazonS3ReadOnlyAccess"
}

################################
# ATTACH SSM MANAGED INSTANCE CORE POLICY
################################
resource "aws_iam_role_policy_attachment" "ssm_attach" {
  role       = aws_iam_role.infra_role.name
  policy_arn = "arn:aws:iam::aws:policy/AmazonSSMManagedInstanceCore"
}
