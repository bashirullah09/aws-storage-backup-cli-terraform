resource "aws_s3_bucket" "assets" {
  bucket = var.bucket_name
  tags   = { Project = "aws-lab4" }
}

resource "aws_s3_bucket_versioning" "assets" {
  bucket = aws_s3_bucket.assets.id
  versioning_configuration { status = "Enabled" }
}

resource "aws_s3_bucket_public_access_block" "assets" {
  bucket                  = aws_s3_bucket.assets.id
  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}

resource "aws_s3_bucket_lifecycle_configuration" "assets" {
  depends_on = [aws_s3_bucket_versioning.assets]
  bucket     = aws_s3_bucket.assets.id

  rule {
    id     = "archive-uploads"
    status = "Enabled"

    filter { prefix = "uploads/" }

    transition {
      days          = 30
      storage_class = "STANDARD_IA"
    }
    transition {
      days          = 90
      storage_class = "GLACIER"
    }
    transition {
      days          = 365
      storage_class = "DEEP_ARCHIVE"
    }
    noncurrent_version_expiration { noncurrent_days = 30 }
  }
}

resource "aws_cloudfront_origin_access_control" "assets" {
  name                              = "${var.bucket_name}-oac"
  origin_access_control_origin_type = "s3"
  signing_behavior                  = "always"
  signing_protocol                  = "sigv4"
}

resource "aws_cloudfront_distribution" "assets" {
  enabled             = true
  default_root_object = "index.html"

  origin {
    domain_name              = aws_s3_bucket.assets.bucket_regional_domain_name
    origin_id                = "s3-assets"
    origin_access_control_id = aws_cloudfront_origin_access_control.assets.id
  }

  default_cache_behavior {
    target_origin_id       = "s3-assets"
    viewer_protocol_policy = "redirect-to-https"
    allowed_methods        = ["GET", "HEAD"]
    cached_methods         = ["GET", "HEAD"]
    forwarded_values {
      query_string = false
      cookies { forward = "none" }
    }
  }

  restrictions {
    geo_restriction {
      restriction_type = "none"
    }
  }
  viewer_certificate { cloudfront_default_certificate = true }
}

resource "aws_security_group" "efs" {
  name        = "lab4-tf-efs-sg"
  description = "Allow NFS TCP 2049 from VPC"
  vpc_id      = var.vpc_id

  ingress {
    from_port   = 2049
    to_port     = 2049
    protocol    = "tcp"
    cidr_blocks = [var.vpc_cidr]
  }
  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}

resource "aws_efs_file_system" "shared" {
  encrypted = true
  tags = {
    Name   = "lab4-tf-efs"
    Backup = "daily"
  }
}

resource "aws_efs_mount_target" "targets" {
  count           = length(var.efs_subnet_ids)
  file_system_id  = aws_efs_file_system.shared.id
  subnet_id       = var.efs_subnet_ids[count.index]
  security_groups = [aws_security_group.efs.id]
}

resource "aws_backup_vault" "primary" {
  name = "lab4-tf-backup-vault"
}

resource "aws_backup_vault" "dr" {
  provider = aws.dr
  name     = "lab4-tf-backup-vault-dr"
}

data "aws_caller_identity" "current" {}

resource "aws_iam_role" "backup" {
  name = "lab4-tf-backup-role"
  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Effect    = "Allow"
      Principal = { Service = "backup.amazonaws.com" }
      Action    = "sts:AssumeRole"
    }]
  })
}

resource "aws_iam_role_policy_attachment" "backup" {
  role       = aws_iam_role.backup.name
  policy_arn = "arn:aws:iam::aws:policy/service-role/AWSBackupServiceRolePolicyForBackup"
}

resource "aws_backup_plan" "daily" {
  name = "lab4-tf-daily-plan"

  rule {
    rule_name         = "daily-efs-dr"
    target_vault_name = aws_backup_vault.primary.name
    schedule          = "cron(0 2 * * ? *)"

    lifecycle { delete_after = 7 }

    copy_action {
      destination_vault_arn = "arn:aws:backup:${var.backup_copy_region}:${data.aws_caller_identity.current.account_id}:backup-vault:${aws_backup_vault.dr.name}"
      lifecycle { delete_after = 7 }
    }
  }
}

resource "aws_backup_selection" "by_tag" {
  name         = "lab4-tf-backup-daily-tag"
  iam_role_arn = aws_iam_role.backup.arn
  plan_id      = aws_backup_plan.daily.id

  selection_tag {
    type  = "STRINGEQUALS"
    key   = "Backup"
    value = "daily"
  }
}
