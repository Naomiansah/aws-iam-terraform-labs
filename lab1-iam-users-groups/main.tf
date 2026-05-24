resource "aws_iam_group" "developers" {
  name = "Developers"
 
}

resource "aws_iam_user" "naomi_dev" {
  name = "naomi-dev"
 

  
}

resource "aws_iam_user_group_membership" "developers_membership" {
  user = aws_iam_user.naomi_dev.name
  

  groups = [
  
    aws_iam_group.developers.name,
  ]
}



resource "aws_iam_group_policy_attachment" "developers_s3_readonly" {
  group      = aws_iam_group.developers.name
  policy_arn = "arn:aws:iam::aws:policy/AmazonS3ReadOnlyAccess"
}