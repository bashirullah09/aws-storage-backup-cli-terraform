variable "region" {
  type    = string
  default = "ap-south-1"
}

variable "backup_copy_region" {
  type    = string
  default = "ap-southeast-1"
}

variable "vpc_id" {
  type = string
}

variable "vpc_cidr" {
  type    = string
  default = "10.20.0.0/16"
}

variable "efs_subnet_ids" {
  type = list(string)
}

variable "bucket_name" {
  type = string
}
