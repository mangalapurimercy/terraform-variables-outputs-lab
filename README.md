# Terraform – Variables and Outputs Lab

## Task
Generate a lab report file from the `terraform_lab` and `environment` input variables, expose the generated path as an output, apply once with defaults and once with different inputs.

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

## What I did
1. Installed Terraform in WSL Ubuntu and created the project folder.
2. Declared two input variables with defaults, types and validation rules.
3. Built the file name from both variables in `locals` and used `templatefile()` to fill the report content.
4. Exposed the absolute file path as the `report_path` output, plus the content and MD5 checksum.
5. Ran `terraform init`, `fmt`, `validate`, then applied with defaults (run 1) and with `-var-file=prod.tfvars` (run 2).

## How I verified
- Plan: run 1 showed 1 to add; run 2 showed 1 to add, 1 to destroy, because changing the file name forces a replacement.
- Output: `terraform output` showed the new path and content after each run, matching the inputs.
- File: `cat` of each report showed the correct project and environment; the MD5 checksum was different in each run.
- Idempotency: running `terraform plan` again after apply showed "No changes".
- Validation: `terraform plan -var="environment=uat"` failed with my custom error message.

## What I learned
Variables make one configuration reusable for different environments, and outputs expose results to the user. Changing an attribute like the file name replaces the resource instead of updating it. To keep the dev and prod files side by side, I could use Terraform workspaces.
