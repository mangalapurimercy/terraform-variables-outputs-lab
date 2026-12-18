locals {
  report_file_name = "${var.project_name}-${var.environment}-lab-report.txt"
  report_path      = "${path.module}/reports/${local.report_file_name}"
}

resource "local_file" "lab_report" {
  filename        = local.report_path
  file_permission = "0644"

  content = templatefile("${path.module}/templates/report.tftpl", {
    project_name = var.project_name
    environment  = var.environment
    file_name    = local.report_file_name
  })
}
