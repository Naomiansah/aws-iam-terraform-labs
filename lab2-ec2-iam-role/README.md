# EC2 IAM Role Lab with Terraform

## Business Scenario

A company hosts static website assets in Amazon S3 and uses EC2 instances for administrative and deployment-related tasks.

The engineering team wants EC2 instances to securely access the S3 bucket without hardcoding AWS credentials on the server.

To enforce security best practices and least privilege access, IAM Roles are attached to EC2 instances with AmazonS3ReadOnlyAccess permissions.

This allows the EC2 instances to:

- List S3 buckets
- Read objects from S3

while preventing unauthorized upload or modification actions.

## Objectives

- Create an IAM Role for EC2
- Attach AmazonS3ReadOnlyAccess policy
- Create an IAM Instance Profile
- Launch an EC2 instance with the IAM Role attached
- Test S3 access from inside the EC2 instance
- Verify least privilege using AccessDenied testing

---

## AWS Services Used

- IAM
- EC2
- S3
- STS

---

## Terraform Resources Used

- aws_iam_role
- aws_iam_role_policy_attachment
- aws_iam_instance_profile
- aws_security_group
- aws_instance
- aws_ami

---

## Architecture Diagram

![EC2 IAM Role Architecture](images/iam-ec2-role-architecture.png)

---

## IAM Role Flow

Terraform creates:

1. IAM Role trusted by EC2
2. S3 ReadOnly policy attachment
3. IAM Instance Profile
4. Security Group for SSH
5. EC2 instance with IAM Role attached

The EC2 instance automatically receives temporary credentials through AWS STS.

---

## Security Concepts Demonstrated

### Least Privilege

The EC2 instance can:

- List S3 buckets
- Read objects

But cannot:

- Upload objects to S3

### No Hardcoded Credentials

No AWS access keys were stored on the EC2 instance.

Authentication was handled automatically through the IAM Role.

### Restricted SSH Access

SSH access was restricted to a specific public IP using `/32` CIDR notation.

---

## Terraform Commands Used

```bash
terraform init
terraform validate
terraform plan
terraform apply
```
