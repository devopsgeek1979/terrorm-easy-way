TF_DIR=terraform

.PHONY: tf-init tf-fmt tf-validate tf-plan tf-apply tf-output tf-destroy tf-plan-all tf-apply-all

tf-init:
	cd $(TF_DIR) && terraform init

tf-fmt:
	cd $(TF_DIR) && terraform fmt

tf-validate:
	cd $(TF_DIR) && terraform validate

tf-plan:
	cd $(TF_DIR) && terraform plan -var-file=terraform.tfvars

tf-apply:
	cd $(TF_DIR) && terraform apply -var-file=terraform.tfvars

tf-output:
	cd $(TF_DIR) && terraform output

tf-destroy:
	cd $(TF_DIR) && terraform destroy -var-file=terraform.tfvars

tf-plan-all:
	cd $(TF_DIR) && terraform plan -var-file=terraform.tfvars -var-file=vm-lifecycle.auto.tfvars

tf-apply-all:
	cd $(TF_DIR) && terraform apply -var-file=terraform.tfvars -var-file=vm-lifecycle.auto.tfvars
