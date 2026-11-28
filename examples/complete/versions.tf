terraform {
  required_version = ">= 1.5.0"

  required_providers {
    mgc = {
      source  = "MagaluCloud/mgc"
      version = ">= 0.56.0"
    }
    random = {
      source  = "hashicorp/random"
      version = ">= 3.5.0"
    }
  }
}

provider "mgc" {
  region  = var.region
  api_key = var.api_key
}
