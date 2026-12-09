variable "resource_provider_registrations" {
  description = <<EOT
Map of resource_provider_registrations, attributes below
Required:
    - name
Optional:
    - feature (block):
        - name (required)
        - registered (required)
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
        - update (optional)
EOT

  type = map(object({
    name = string
    feature = optional(list(object({
      name       = string
      registered = bool
    })))
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
      update = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.resource_provider_registrations : (
        v.feature == null || alltrue([for item in v.feature : (length(item.name) > 0)])
      )
    ])
    error_message = "must not be empty"
  }
  # Note: 1 additional provider-side validator is enforced at apply time but not mirrored as validation{} blocks here (bespoke or non-mechanically-translatable).
}

