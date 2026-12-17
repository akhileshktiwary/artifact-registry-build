variable "project_id" {
  description = "Google Cloud project ID."
  type        = string
}

variable "region" {
  description = "Repository region."
  type        = string
  default     = "asia-south1"
}

variable "repository_id" {
  description = "Artifact Registry repository ID."
  type        = string
  default     = "portfolio-builds"
}
