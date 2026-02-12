# Output the number of session hosts created
output "session_host_count" {
  description = "The number of VMs created"
  value       = var.rdsh_count
}