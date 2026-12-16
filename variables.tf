variable "api_management_identity_provider_facebooks" {
  description = <<EOT
Map of api_management_identity_provider_facebooks, attributes below
Required:
    - api_management_name
    - app_id
    - app_secret (or both of the two fields below)
    - app_secret_key_vault_id (with app_secret_key_vault_secret_name, reads app_secret from Key Vault instead)
    - app_secret_key_vault_secret_name (with app_secret_key_vault_id, reads app_secret from Key Vault instead)
    - resource_group_name
Optional:
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
        - update (optional)
EOT

  type = map(object({
    api_management_name              = string
    app_id                           = string
    app_secret                       = optional(string)
    app_secret_key_vault_id          = optional(string)
    app_secret_key_vault_secret_name = optional(string)
    resource_group_name              = string
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
      update = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.api_management_identity_provider_facebooks : (
        v.app_secret != null || (v.app_secret_key_vault_id != null && v.app_secret_key_vault_secret_name != null)
      )
    ])
    error_message = "must set app_secret, or both app_secret_key_vault_id and app_secret_key_vault_secret_name"
  }
  validation {
    condition = alltrue([
      for k, v in var.api_management_identity_provider_facebooks : (
        (v.app_secret_key_vault_id == null) == (v.app_secret_key_vault_secret_name == null)
      )
    ])
    error_message = "must set both app_secret_key_vault_id and app_secret_key_vault_secret_name, or neither"
  }
  validation {
    condition = alltrue([
      for k, v in var.api_management_identity_provider_facebooks : (
        length(v.resource_group_name) <= 90
      )
    ])
    error_message = "[from resourcegroups.ValidateName: invalid when len(value) > 90]"
  }
  validation {
    condition = alltrue([
      for k, v in var.api_management_identity_provider_facebooks : (
        !endswith(v.resource_group_name, ".")
      )
    ])
    error_message = "[from resourcegroups.ValidateName: must not end with \".\"]"
  }
  validation {
    condition = alltrue([
      for k, v in var.api_management_identity_provider_facebooks : (
        length(v.resource_group_name) != 0
      )
    ])
    error_message = "[from resourcegroups.ValidateName: invalid when len(value) == 0]"
  }
  validation {
    condition = alltrue([
      for k, v in var.api_management_identity_provider_facebooks : (
        can(regex("^[-\\w._()]+$", v.resource_group_name))
      )
    ])
    error_message = "[from resourcegroups.ValidateName: must match ^[-\\w._()]+$]"
  }
  validation {
    condition = alltrue([
      for k, v in var.api_management_identity_provider_facebooks : (
        can(regex("^[0-9a-zA-Z-]{1,50}$", v.api_management_name))
      )
    ])
    error_message = "[from validate.ApiManagementServiceName: must match ^[0-9a-zA-Z-]{1,50}$]"
  }
  validation {
    condition = alltrue([
      for k, v in var.api_management_identity_provider_facebooks : (
        length(v.app_id) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.api_management_identity_provider_facebooks : (
        v.app_secret == null || (length(v.app_secret) > 0)
      )
    ])
    error_message = "must not be empty"
  }
}

