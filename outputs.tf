output "enabled" {
  description = "Whether the module is enabled"
  value       = local.enabled
}

output "id" {
  description = "ID of the API Gateway resource"
  value       = try(aws_api_gateway_resource.this[0].id, null)
}

output "path" {
  description = "Full path of the resource"
  value       = try(aws_api_gateway_resource.this[0].path, null)
}
