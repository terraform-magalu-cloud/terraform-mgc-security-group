output "id" {
  description = "The ID of the created security group."
  value       = module.default_sg.id
}

output "name" {
  description = "The name of the created security group."
  value       = module.default_sg.name
}

output "rules" {
  description = "The list of rules associated with the security group."
  value       = module.default_sg.rules
}
