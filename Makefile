TF := terraform
PROJECT_ID ?= $(TF_VAR_project_id)
REGION ?= asia-south1
REPOSITORY ?= portfolio-builds
IMAGE_NAME ?= sample-api
IMAGE_TAG ?= dev

.PHONY: init fmt validate plan apply build

init:
	$(TF) init

fmt:
	$(TF) fmt -recursive

validate:
	$(TF) validate

plan:
	$(TF) plan

apply:
	$(TF) apply

build:
	gcloud builds submit --project=$(PROJECT_ID) --tag=$(REGION)-docker.pkg.dev/$(PROJECT_ID)/$(REPOSITORY)/$(IMAGE_NAME):$(IMAGE_TAG) .
