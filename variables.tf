variable "fms_admin_accounts" {
  description = <<EOT
Map of fms_admin_accounts, attributes below
Optional:
    - account_id
    - timeouts (block):
        - create (optional)
        - delete (optional)
EOT

  type = map(object({
    account_id = optional(string)
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
    }))
  }))
  # Note: 1 additional provider-side validator is enforced at apply time but not mirrored as validation{} blocks here (bespoke or non-mechanically-translatable).
}

