output "cloudfront_domain" {
  value = aws_cloudfront_distribution.assets.domain_name
}

output "efs_id" {
  value = aws_efs_file_system.shared.id
}
