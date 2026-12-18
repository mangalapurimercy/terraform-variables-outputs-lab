output "report_path" {
  description = "Absolute path of the generated report"
  value       = abspath(local_file.lab_report.filename)
}

output "report_content" {
  description = "Content of the report"
  value       = local_file.lab_report.content
}

output "report_checksum_md5" {
  description = "MD5 checksum of the report content"
  value       = local_file.lab_report.content_md5
}
