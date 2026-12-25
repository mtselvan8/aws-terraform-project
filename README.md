# aws-terraform-project
This project provisions AWS infrastructure using Terraform and automates deployment through GitHub Actions.
## AWS Resources Created

- VPC
- Two Public Subnets
- Internet Gateway
- Route Table and Associations
- Security Group
- EC2 Instance
- Elastic IP
- S3 Bucket
- IAM Role
- IAM Instance Profile

## Terraform Modules

### Networking 
Creates:
- VPC
- Public Subnets
- Internet Gateway
- Route Table
- Route Table Associations
- Security Group

### Compute 
Creates:
- EC2 Instance
- Elastic IP
- Elastic IP Association

## S3 Configuration

- Bucket versioning enabled
- Server-side encryption enabled
- Public access blocked

## EC2 Configuration

- OS: Amazon Linux 2023
- Web Server: Nginx
- User Data installs and starts Nginx.
- page served through the Elastic IP.

## GitHub Actions Workflow

The workflow runs automatically when code is pushed to the `main` branch.

Workflow steps:

1. Checkout source code
2. Terraform Format
3. Terraform Init
4. Terraform Validate
5. Terraform Plan
6. Upload Plan Artifact
7. Manual Approval
8. Terraform Apply
9. Terraform Outputs
## Remote State

Terraform state is stored in an S3 backend with encryption, versioning and state locking.

## Deployment URL
http://3.95.112.45

## Tools Used

- AWS
- Terraform
- Git
- GitHub
- GitHub Actions
- Nginx

## Deployment Result

Infrastructure was successfully provisioned using Terraform.
