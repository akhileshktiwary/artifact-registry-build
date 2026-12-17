# Artifact Registry and Cloud Build

Terraform creates a regional Docker repository. The Makefile builds and pushes a local Docker context with Cloud Build, so a Docker daemon is not required on the workstation.

## Run it

Set `TF_VAR_project_id`, choose a unique `TF_VAR_repository_id`, and run `make init`, `make validate`, and `make plan`. After applying the repository, run `make build IMAGE_NAME=sample-api IMAGE_TAG=dev`.

The build command uploads the current directory to Cloud Build. Review the Docker context and `.dockerignore` before running it; do not include credentials or private files.
