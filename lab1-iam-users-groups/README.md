# IAM Users and Groups Lab with Terraform

## Business Scenario

A company wants developers to view Amazon S3 buckets without granting full administrative access.

The goal is to implement least privilege access using AWS IAM and Terraform.

---

## Objectives

- Create IAM users
- Create IAM groups
- Attach AmazonS3ReadOnlyAccess policy
- Test least privilege access using AWS CLI
- Verify denied upload actions

---

## AWS Services Used

- AWS IAM
- Amazon S3
- AWS CLI
- Terraform

---

## Terraform Resources Used

- aws_iam_user
- aws_iam_group
- aws_iam_user_group_membership
- aws_iam_group_policy_attachment

---

## Architecture Diagram

![IAM Architecture](./images/iam-architecture.png)

---

## Project Structure

```text
lab1-iam-users-groups/
│
├── main.tf
├── provider.tf
├── variables.tf
├── terraform.tfvars
├── outputs.tf
├── README.md
└── .gitignore

Terraform Workflow

Initialize Terraform
terraform init

Validate Configuration
terraform validate

Preview Infrastructure
terraform plan

Deploy Infrastructure
terraform apply

IAM Architecture Flow

Terraform provisions:

IAM Group: Developers
IAM User: naomi-dev
Group Membership
AmazonS3ReadOnlyAccess Policy Attachment

The IAM user inherits permissions from the Developers group.

AWS CLI Permission Testing
Verify Identity
aws sts get-caller-identity --profile naomi-dev
List S3 Buckets (Allowed)
aws s3 ls --profile naomi-dev

✅ Successfully listed S3 buckets.

Upload Object to S3 (Denied)
aws s3 cp test.txt s3://your-bucket-name/ --profile naomi-dev

❌ AccessDenied

Reason:

No identity-based policy allows the s3:PutObject action
Key IAM Concepts Learned
Least Privilege Access

The IAM user was only granted the minimum permissions required.

Allowed:

s3:ListBucket
s3:GetObject

Denied:

s3:PutObject
IAM Group Inheritance

Permissions attached to the Developers group were inherited by the IAM user.

Terraform Resource References

Terraform resources referenced each other dynamically instead of hardcoding values.

Example:

group = aws_iam_group.developers.name

Lessons Learned

IAM groups simplify permission management
AWS managed policies help enforce standard access controls
Terraform state tracks infrastructure changes
Terraform references automatically build dependencies
AWS CLI is useful for testing IAM permissions practically
```
