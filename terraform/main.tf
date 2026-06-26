provider "google" {
  project = var.project_id
  region  = var.region
}

resource "google_storage_bucket" "film_room_video_bucket" {
  name     = var.bucket_name
  location = var.region
  force_destroy = true

  uniform_bucket_level_access = true

  cors {
    origin          = ["*"]
    method          = ["GET", "PUT", "POST", "HEAD"]
    response_header = ["Content-Type"]
    max_age_seconds = 3600
  }
}