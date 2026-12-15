terraform {
  required_providers {
    google = {
      source  = "hashicorp/google"
      version = "6.5.0"
    }
  }
}

provider "google" {
  credentials = file("../../imat-td-2026-202306249-b65198b2fb11.json")

  project = var.gcp-project
  region  = var.gcp-region
  zone    = var.gcp-zone
}