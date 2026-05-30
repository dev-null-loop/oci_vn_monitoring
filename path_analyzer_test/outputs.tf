output "id" {
  description = "The OCID of the path analyzer test."
  value       = oci_vn_monitoring_path_analyzer_test.this.id
}

output "state" {
  description = "The current state of the path analyzer test."
  value       = oci_vn_monitoring_path_analyzer_test.this.state
}

output "time_created" {
  description = "The date and time the path analyzer test was created, expressed in RFC 3339 timestamp format."
  value       = oci_vn_monitoring_path_analyzer_test.this.time_created
}

output "time_updated" {
  description = "The date and time the path analyzer test was updated, expressed in RFC 3339 timestamp format."
  value       = oci_vn_monitoring_path_analyzer_test.this.time_updated
}
