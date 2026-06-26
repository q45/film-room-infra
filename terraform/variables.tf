variable "project_id" {
  type        = string
  description = "GCP project ID"
}

variable "region" {
  type        = string
  default     = "us-central1"
  description = "Region for the GCS bucket"
}

variable "bucket_name" {
  type        = string
  description = "Globally unique name for your GCS bucket"
}