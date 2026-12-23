terraform {
  backend "gcs" {
    bucket = "uptime-demo-7688-tfstate"
    prefix = "terraform/state"
  }
}

module "gke_cluster" {
  source         = "github.com/ArtemKuliniak/tf-google-gke-cluster"
  GOOGLE_REGION  = var.GOOGLE_REGION
  GOOGLE_PROJECT = var.GOOGLE_PROJECT
  GKE_NUM_NODES  = var.GKE_NUM_NODES
}
