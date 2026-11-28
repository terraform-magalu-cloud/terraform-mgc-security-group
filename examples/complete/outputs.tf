output "id" {
  description = "The ID of the created security group."
  value       = module.complete_sg.id
}

output "name" {
  description = "The name of the created security group."
  value       = module.complete_sg.name
}

output "rules" {
  description = "The list of rules associated with the security group."
  value       = module.complete_sg.rules
}

output "rules_by_key" {
  description = "The map of rules associated with the security group."
  value       = module.complete_sg.rules_by_key
}

output "disable_default_rules" {
  description = "Whether default rules were disabled for the security group."
  value       = module.complete_sg.disable_default_rules
}

output "attachments" {
  description = "The interface attachments associated with the security group."
  value       = module.complete_sg.attachments
}
