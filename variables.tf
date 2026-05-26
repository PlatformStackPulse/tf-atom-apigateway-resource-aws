variable "rest_api_id" {
  description = "ID of the REST API"
  type        = string
  validation {
    condition     = length(var.rest_api_id) > 0
    error_message = "rest_api_id must not be empty."
  }
}

variable "parent_id" {
  description = "ID of the parent resource"
  type        = string
  validation {
    condition     = length(var.parent_id) > 0
    error_message = "parent_id must not be empty."
  }
}

variable "path_part" {
  description = "Path part for the resource (e.g., users, {id})"
  type        = string
  validation {
    condition     = length(var.path_part) > 0
    error_message = "path_part must not be empty."
  }
}
