output "name" {
  description = "The name of the security group."
  value       = try(mgc_network_security_groups.this[0].name, null)
}

output "id" {
  description = "The unique identifier of the security group."
  value       = try(mgc_network_security_groups.this[0].id, null)
}

output "rules" {
  description = "The map of rule resources associated with the security group."
  value       = mgc_network_security_groups_rules.this
}

output "disable_default_rules" {
  description = "Whether default rules were disabled for the security group."
  value       = try(mgc_network_security_groups.this[0].disable_default_rules, null)
}

output "attachments" {
  description = "The map of interface attachments associated with the security group."
  value       = mgc_network_security_groups_attach.this
}
