terraform {
  # Uncomment and configure for remote state storage
  # backend "s3" {
  #   bucket = "terraform-state"
  #   key    = "huawei-cloud-rds/terraform.tfstate"
  #   region = "ap-southeast-3"
  # }

  required_providers {
    huaweicloud = {
      source  = "huaweicloud/huaweicloud"
      version = ">= 1.36.0"
    }
  }
}

provider "huaweicloud" {
  region = var.region
}
