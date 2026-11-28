output "name" {
  description = "The name of the created security group."
  value       = module.example.name
}

output "id" {
  description = "The ID of the created security group."
  value       = module.example.id
}

output "rules" {
  description = "The rules associated with the created security group."
  value       = module.example.rules
}

output "rules_by_key" {
  description = "The map of rules associated with the created security group."
  value       = module.example.rules_by_key
}

output "disable_default_rules" {
  description = "Whether default rules are disabled for the security group."
  value       = module.example.disable_default_rules
}

output "attachments" {
  description = "The interface attachments associated with the created security group."
  value       = module.example.attachments
}
