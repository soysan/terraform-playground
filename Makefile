SHELL := /bin/zsh

TF_DIR := envs/local
AWS_REGION ?= ap-northeast-1
AWS_ACCESS_KEY_ID ?= test
AWS_SECRET_ACCESS_KEY ?= test
AWS_ENDPOINT_URL ?= http://localhost:4566

.PHONY: up down logs init fmt validate plan apply destroy clean

up:
	docker compose up -d

down:
	docker compose down

logs:
	docker compose logs -f localstack

init:
	cd $(TF_DIR) && terraform init

fmt:
	cd $(TF_DIR) && terraform fmt -recursive

validate:
	cd $(TF_DIR) && terraform validate

plan:
	cd $(TF_DIR) && terraform plan -var-file=.terraform.tfvars

apply:
	cd $(TF_DIR) && terraform apply -var-file=.terraform.tfvars

destroy:
	cd $(TF_DIR) && terraform destroy

clean:
	rm -rf $(TF_DIR)/.terraform $(TF_DIR)/terraform.tfstate $(TF_DIR)/terraform.tfstate.* $(TF_DIR)/.terraform.lock.hcl

export AWS_REGION
export AWS_ACCESS_KEY_ID
export AWS_SECRET_ACCESS_KEY
export AWS_ENDPOINT_URL
