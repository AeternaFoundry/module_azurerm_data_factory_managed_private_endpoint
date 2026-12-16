variable "data_factory_managed_private_endpoints" {
  description = <<EOT
Map of data_factory_managed_private_endpoints, attributes below
Required:
    - data_factory_id
    - name
    - target_resource_id
Optional:
    - fqdns
    - subresource_name
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
EOT

  type = map(object({
    data_factory_id    = string
    name               = string
    target_resource_id = string
    fqdns              = optional(list(string))
    subresource_name   = optional(string)
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.data_factory_managed_private_endpoints : (
        can(regex("^([[:alnum:]][-._[:alnum:]]{0,78}[_[:alnum:]])$", v.name))
      )
    ])
    error_message = "invalid Data Factory Managed Private Endpoint name, must match the regular expression ^^([[:alnum:]][-._[:alnum:]]{0,78}[_[:alnum:]])$"
  }
  validation {
    condition = alltrue([
      for k, v in var.data_factory_managed_private_endpoints : (
        can(regex("^(/[^/]+/[^/]+)+$", v.data_factory_id))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  validation {
    condition = alltrue([
      for k, v in var.data_factory_managed_private_endpoints : (
        can(regex("^(/[^/]+/[^/]+)+$", v.target_resource_id))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  validation {
    condition = alltrue([
      for k, v in var.data_factory_managed_private_endpoints : (
        v.fqdns == null || (alltrue([for x in v.fqdns : length(x) > 0]))
      )
    ])
    error_message = "must not be empty"
  }
  # Note: 1 additional provider-side validator is enforced at apply time but not mirrored as validation{} blocks here (bespoke or non-mechanically-translatable).
}

