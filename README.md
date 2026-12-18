# Terraform – Variables and Outputs Lab

## Task
Generate a lab report file from the terraform_lab and environment input variables, expose the generated path as an output, apply once with defaults and once with different inputs.

## Files
| File | Purpose |
|---|---|
| versions.tf | Terraform version and hashicorp/local provider |
| variables.tf | `project_name` (default terraform-lab) and `environment` (default dev) with validation |
| main.tf | `local_file` resource that writes `reports/<project>-<env>-lab-report.txt` |
| templates/report.tftpl | Report content template |
| outputs.tf | `report_path`, `report_content`, `report_checksum_md5` |
| prod.tfvars | Inputs for run 2 (payments-api / prod) |
| screenshots/ | Evidence of both runs |

## Results
| | Run 1 (defaults) | Run 2 (prod.tfvars) |
|---|---|---|
| Inputs | terraform-lab / dev | payments-api / prod |
| Plan | 1 to add | 1 to add, 1 to destroy (file replaced) |
| report_path | /home/mercy/terraform-variables-outputs-lab/reports/terraform-lab-dev-lab-report.txt | /home/mercy/terraform-variables-outputs-lab/reports/payments-api-prod-lab-report.txt |
| MD5 | 943b97f59bac78cb2e2851dbfb3df51c | RUN2_CHECKSUM |

