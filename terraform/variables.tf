variable "GOOGLE_PROJECT" {
  type        = string
  description = "GCP project ID"
}

variable "GOOGLE_REGION" {
  type        = string
  default     = "us-central1-c"
  description = "GCP zone or region for the cluster"
}

variable "GKE_NUM_NODES" {
  type        = number
  default     = 2
  description = "Number of nodes in the node pool"
}
