# AWS Storage, CDN, and Backup Pipeline (CLI & Terraform)

End-to-end AWS cloud storage and disaster recovery architecture implementing private object delivery via CloudFront Origin Access Control (OAC), lifecycle archiving, presigned uploads, shared multi-AZ EFS file storage, and cross-region AWS Backup. Built first through the AWS Console/CLI and then reproduced as modular Terraform Infrastructure as Code (IaC).

## Architecture Overview

- Primary Region: ap-south-1 (Mumbai)
- Disaster Recovery Region: ap-southeast-1 (Singapore)
- Networking: VPC lab-4-vpc-vpc (vpc-00afef11984d1031e, CIDR 10.20.0.0/16)
- Object Storage & CDN:
  - CLI Bucket: lab-4-bashirullah09-assets
  - Terraform Bucket: lab-4-bashirullah09-assets-tf (versioned, public access blocked, OAC bucket policy)
  - CloudFront Distribution: d2yf2fuy5q4ebx.cloudfront.net
- Shared File Storage: EFS fs-05607cb1af0c0e62f with mount targets in AZ-a (subnet-033d8fee0247263a2) and AZ-b (subnet-0768e8f56437461a1), secured by lab4-tf-efs-sg (TCP 2049)
- Backup & DR: AWS Backup vault, plan (lab4-tf-daily-plan), IAM role (lab4-tf-backup-role), tag-based selection (Backup=daily), and cross-region copy to ap-southeast-1

## Key Features

- Private S3 delivery restricted to CloudFront via Origin Access Control (OAC)
- S3 versioning with delete-marker restoration and lifecycle rules
- Time-limited (5-minute) presigned PUT uploads
- Highly available EFS file system mounted across two Availability Zones
- Automated daily backups with cross-region replication to ap-southeast-1

## Repository Structure

aws-lab4/
├── .gitignore
├── README.md
├── docs/
│   └── aws-lab4.md          # Console & AWS CLI implementation and verification notes
└── terraform/
    ├── providers.tf         # AWS provider and multi-region setup
    ├── variables.tf         # Configurable variables and tags
    ├── main.tf              # S3, CloudFront OAC, EFS, SG, and AWS Backup resources
    └── outputs.tf           # Distribution domain, IDs, and key outputs

## Verification Summary

- Console & CLI: Verified subnet layout, private S3 delivery through CloudFront OAC, lifecycle policies, version delete-marker recovery, 5-minute presigned PUT uploads, EFS mount targets, and AWS Backup job completion.
- Terraform: Initialized, validated, planned (16 resources), and successfully applied the complete infrastructure stack.

## Deployment (Terraform)

cd terraform
terraform init
terraform validate
terraform plan
terraform apply
