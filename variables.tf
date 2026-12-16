variable "windows_virtual_machines" {
  description = <<EOT
Map of windows_virtual_machines, attributes below
Required:
    - location
    - name
    - network_interface_ids
    - resource_group_name
    - size
    - os_disk (block):
        - caching (required)
        - diff_disk_settings (optional, block):
            - option (required)
            - placement (optional)
        - disk_encryption_set_id (optional)
        - disk_size_gb (optional)
        - name (optional)
        - secure_vm_disk_encryption_set_id (optional)
        - security_encryption_type (optional)
        - storage_account_type (optional)
        - write_accelerator_enabled (optional)
Optional:
    - admin_password
    - admin_password_key_vault_id (with admin_password_key_vault_secret_name, reads admin_password from Key Vault instead)
    - admin_password_key_vault_secret_name (with admin_password_key_vault_id, reads admin_password from Key Vault instead)
    - admin_username
    - allow_extension_operations
    - automatic_updates_enabled
    - availability_set_id
    - bypass_platform_safety_checks_on_user_schedule_enabled
    - capacity_reservation_group_id
    - computer_name
    - custom_data
    - custom_data_key_vault_id (with custom_data_key_vault_secret_name, reads custom_data from Key Vault instead)
    - custom_data_key_vault_secret_name (with custom_data_key_vault_id, reads custom_data from Key Vault instead)
    - dedicated_host_group_id
    - dedicated_host_id
    - disk_controller_type
    - edge_zone
    - encryption_at_host_enabled
    - eviction_policy
    - extensions_time_budget
    - hotpatching_enabled
    - license_type
    - max_bid_price
    - os_managed_disk_id
    - patch_assessment_mode
    - patch_mode
    - platform_fault_domain
    - priority
    - provision_vm_agent
    - proximity_placement_group_id
    - reboot_setting
    - secure_boot_enabled
    - source_image_id
    - tags
    - timezone
    - user_data
    - virtual_machine_scale_set_id
    - vtpm_enabled
    - zone
    - additional_capabilities (block):
        - hibernation_enabled (optional)
        - ultra_ssd_enabled (optional)
    - additional_unattend_content (block):
        - content (required)
        - setting (required)
    - boot_diagnostics (block):
        - storage_account_uri (optional)
    - gallery_application (block):
        - automatic_upgrade_enabled (optional)
        - configuration_blob_uri (optional)
        - order (optional)
        - tag (optional)
        - treat_failure_as_deployment_failure_enabled (optional)
        - version_id (required)
    - identity (block):
        - identity_ids (optional)
        - type (required)
    - os_image_notification (block):
        - timeout (optional)
    - plan (block):
        - name (required)
        - product (required)
        - publisher (required)
    - secret (block):
        - certificate (required, block):
            - store (required)
            - url (required)
        - key_vault_id (required)
    - source_image_reference (block):
        - offer (required)
        - publisher (required)
        - sku (required)
        - version (required)
    - termination_notification (block):
        - enabled (required)
        - timeout (optional)
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
        - update (optional)
    - winrm_listener (block):
        - certificate_url (optional)
        - protocol (required)
EOT

  type = map(object({
    location                                               = string
    name                                                   = string
    network_interface_ids                                  = list(string)
    resource_group_name                                    = string
    size                                                   = string
    admin_password                                         = optional(string)
    admin_password_key_vault_id                            = optional(string)
    admin_password_key_vault_secret_name                   = optional(string)
    admin_username                                         = optional(string)
    allow_extension_operations                             = optional(bool)
    automatic_updates_enabled                              = optional(bool)
    availability_set_id                                    = optional(string)
    bypass_platform_safety_checks_on_user_schedule_enabled = optional(bool)
    capacity_reservation_group_id                          = optional(string)
    computer_name                                          = optional(string)
    custom_data                                            = optional(string)
    custom_data_key_vault_id                               = optional(string)
    custom_data_key_vault_secret_name                      = optional(string)
    dedicated_host_group_id                                = optional(string)
    dedicated_host_id                                      = optional(string)
    disk_controller_type                                   = optional(string)
    edge_zone                                              = optional(string)
    encryption_at_host_enabled                             = optional(bool)
    eviction_policy                                        = optional(string)
    extensions_time_budget                                 = optional(string)
    hotpatching_enabled                                    = optional(bool)
    license_type                                           = optional(string)
    max_bid_price                                          = optional(number)
    os_managed_disk_id                                     = optional(string)
    patch_assessment_mode                                  = optional(string)
    patch_mode                                             = optional(string)
    platform_fault_domain                                  = optional(number)
    priority                                               = optional(string)
    provision_vm_agent                                     = optional(bool)
    proximity_placement_group_id                           = optional(string)
    reboot_setting                                         = optional(string)
    secure_boot_enabled                                    = optional(bool)
    source_image_id                                        = optional(string)
    tags                                                   = optional(map(string))
    timezone                                               = optional(string)
    user_data                                              = optional(string)
    virtual_machine_scale_set_id                           = optional(string)
    vtpm_enabled                                           = optional(bool)
    zone                                                   = optional(string)
    os_disk = object({
      caching = string
      diff_disk_settings = optional(object({
        option    = string
        placement = optional(string)
      }))
      disk_encryption_set_id           = optional(string)
      disk_size_gb                     = optional(number)
      name                             = optional(string)
      secure_vm_disk_encryption_set_id = optional(string)
      security_encryption_type         = optional(string)
      storage_account_type             = optional(string)
      write_accelerator_enabled        = optional(bool)
    })
    additional_capabilities = optional(object({
      hibernation_enabled = optional(bool)
      ultra_ssd_enabled   = optional(bool)
    }))
    additional_unattend_content = optional(list(object({
      content = string
      setting = string
    })))
    boot_diagnostics = optional(object({
      storage_account_uri = optional(string)
    }))
    gallery_application = optional(list(object({
      automatic_upgrade_enabled                   = optional(bool)
      configuration_blob_uri                      = optional(string)
      order                                       = optional(number)
      tag                                         = optional(string)
      treat_failure_as_deployment_failure_enabled = optional(bool)
      version_id                                  = string
    })))
    identity = optional(object({
      identity_ids = optional(set(string))
      type         = string
    }))
    os_image_notification = optional(object({
      timeout = optional(string)
    }))
    plan = optional(object({
      name      = string
      product   = string
      publisher = string
    }))
    secret = optional(list(object({
      certificate = list(object({
        store = string
        url   = string
      }))
      key_vault_id = string
    })))
    source_image_reference = optional(object({
      offer     = string
      publisher = string
      sku       = string
      version   = string
    }))
    termination_notification = optional(object({
      enabled = bool
      timeout = optional(string)
    }))
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
      update = optional(string)
    }))
    winrm_listener = optional(list(object({
      certificate_url = optional(string)
      protocol        = string
    })))
  }))
  validation {
    condition = alltrue([
      for k, v in var.windows_virtual_machines : (
        v.gallery_application == null || (length(v.gallery_application) <= 100)
      )
    ])
    error_message = "Each gallery_application list must contain at most 100 items"
  }
  validation {
    condition = alltrue([
      for k, v in var.windows_virtual_machines : (
        v.secret == null || alltrue([for item in v.secret : (length(item.certificate) >= 1)])
      )
    ])
    error_message = "Each certificate list must contain at least 1 items"
  }
  validation {
    condition = alltrue([
      for k, v in var.windows_virtual_machines : (
        (v.admin_password_key_vault_id == null) == (v.admin_password_key_vault_secret_name == null)
      )
    ])
    error_message = "must set both admin_password_key_vault_id and admin_password_key_vault_secret_name, or neither"
  }
  validation {
    condition = alltrue([
      for k, v in var.windows_virtual_machines : (
        (v.custom_data_key_vault_id == null) == (v.custom_data_key_vault_secret_name == null)
      )
    ])
    error_message = "must set both custom_data_key_vault_id and custom_data_key_vault_secret_name, or neither"
  }
  validation {
    condition = alltrue([
      for k, v in var.windows_virtual_machines : (
        (length(trimspace(v.name)) > 0) && (length(v.name) >= 1 && length(v.name) <= 80) && (can(regex("^[a-zA-Z0-9._-]+$", v.name))) && (can(regex("^[a-zA-Z0-9]", v.name))) && (can(regex("\\w$", v.name))) && (!can(regex("^\\d+$", v.name)))
      )
    ])
    error_message = "all of: must not be empty or only whitespace; must be between 1 and 80 characters; may only contain alphanumeric characters, dots, dashes and underscores; must begin with an alphanumeric character; must end with an alphanumeric character or underscore; cannot contain only numbers"
  }
  validation {
    condition = alltrue([
      for k, v in var.windows_virtual_machines : (
        length(v.resource_group_name) <= 90
      )
    ])
    error_message = "[from resourcegroups.ValidateName: invalid when len(value) > 90]"
  }
  validation {
    condition = alltrue([
      for k, v in var.windows_virtual_machines : (
        !endswith(v.resource_group_name, ".")
      )
    ])
    error_message = "[from resourcegroups.ValidateName: must not end with \".\"]"
  }
  validation {
    condition = alltrue([
      for k, v in var.windows_virtual_machines : (
        length(v.resource_group_name) != 0
      )
    ])
    error_message = "[from resourcegroups.ValidateName: invalid when len(value) == 0]"
  }
  validation {
    condition = alltrue([
      for k, v in var.windows_virtual_machines : (
        can(regex("^[-\\w._()]+$", v.resource_group_name))
      )
    ])
    error_message = "[from resourcegroups.ValidateName: must match ^[-\\w._()]+$]"
  }
  validation {
    condition = alltrue([
      for k, v in var.windows_virtual_machines : (
        length(trimspace(v.location)) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.windows_virtual_machines : (
        v.admin_username == null || ((length(trimspace(v.admin_username)) > 0) && (length(v.admin_username) >= 1 && length(v.admin_username) <= 20) && (!can(regex("\\.$", v.admin_username))))
      )
    ])
    error_message = "all of: must not be empty or only whitespace; must be between 1 and 20 characters; cannot end with a dot (1 further check(s) enforced by the provider, not mirrored here)"
  }
  validation {
    condition = alltrue([
      for k, v in var.windows_virtual_machines : (
        alltrue([for x in v.network_interface_ids : can(regex("^(/[^/]+/[^/]+)+$", x))])
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  validation {
    condition = alltrue([
      for k, v in var.windows_virtual_machines : (
        contains(["None", "ReadOnly", "ReadWrite"], v.os_disk.caching)
      )
    ])
    error_message = "must be one of: \"None\", \"ReadOnly\", \"ReadWrite\""
  }
  validation {
    condition = alltrue([
      for k, v in var.windows_virtual_machines : (
        v.os_disk.storage_account_type == null || (contains(["Premium_LRS", "Standard_LRS", "StandardSSD_LRS", "StandardSSD_ZRS", "Premium_ZRS"], v.os_disk.storage_account_type))
      )
    ])
    error_message = "must be one of: \"Premium_LRS\", \"Standard_LRS\", \"StandardSSD_LRS\", \"StandardSSD_ZRS\", \"Premium_ZRS\""
  }
  validation {
    condition = alltrue([
      for k, v in var.windows_virtual_machines : (
        v.os_disk.diff_disk_settings == null || (contains(["Local"], v.os_disk.diff_disk_settings.option))
      )
    ])
    error_message = "must be one of: \"Local\""
  }
  validation {
    condition = alltrue([
      for k, v in var.windows_virtual_machines : (
        v.os_disk.diff_disk_settings == null || (v.os_disk.diff_disk_settings.placement == null || (contains(["CacheDisk", "NvmeDisk", "ResourceDisk"], v.os_disk.diff_disk_settings.placement)))
      )
    ])
    error_message = "must be one of: \"CacheDisk\", \"NvmeDisk\", \"ResourceDisk\""
  }
  validation {
    condition = alltrue([
      for k, v in var.windows_virtual_machines : (
        v.os_disk.disk_size_gb == null || (v.os_disk.disk_size_gb >= 0 && v.os_disk.disk_size_gb <= 4095)
      )
    ])
    error_message = "must be between 0 and 4095"
  }
  validation {
    condition = alltrue([
      for k, v in var.windows_virtual_machines : (
        v.os_disk.security_encryption_type == null || (contains(["VMGuestStateOnly", "DiskWithVMGuestState"], v.os_disk.security_encryption_type))
      )
    ])
    error_message = "must be one of: \"VMGuestStateOnly\", \"DiskWithVMGuestState\""
  }
  validation {
    condition = alltrue([
      for k, v in var.windows_virtual_machines : (
        v.os_managed_disk_id == null || (can(regex("^(/[^/]+/[^/]+)+$", v.os_managed_disk_id)))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  validation {
    condition = alltrue([
      for k, v in var.windows_virtual_machines : (
        length(v.size) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.windows_virtual_machines : (
        v.additional_unattend_content == null || alltrue([for item in v.additional_unattend_content : (contains(["AutoLogon", "FirstLogonCommands"], item.setting))])
      )
    ])
    error_message = "must be one of: \"AutoLogon\", \"FirstLogonCommands\""
  }
  validation {
    condition = alltrue([
      for k, v in var.windows_virtual_machines : (
        v.availability_set_id == null || (can(regex("^(/[^/]+/[^/]+)+$", v.availability_set_id)))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  validation {
    condition = alltrue([
      for k, v in var.windows_virtual_machines : (
        v.capacity_reservation_group_id == null || (can(regex("^(/[^/]+/[^/]+)+$", v.capacity_reservation_group_id)))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  validation {
    condition = alltrue([
      for k, v in var.windows_virtual_machines : (
        v.custom_data == null || (can(base64decode(v.custom_data)))
      )
    ])
    error_message = "must be valid base64"
  }
  validation {
    condition = alltrue([
      for k, v in var.windows_virtual_machines : (
        v.dedicated_host_id == null || (can(regex("^(/[^/]+/[^/]+)+$", v.dedicated_host_id)))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  validation {
    condition = alltrue([
      for k, v in var.windows_virtual_machines : (
        v.dedicated_host_group_id == null || (can(regex("^(/[^/]+/[^/]+)+$", v.dedicated_host_group_id)))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  validation {
    condition = alltrue([
      for k, v in var.windows_virtual_machines : (
        v.disk_controller_type == null || (contains(["NVMe", "SCSI"], v.disk_controller_type))
      )
    ])
    error_message = "must be one of: \"NVMe\", \"SCSI\""
  }
  validation {
    condition = alltrue([
      for k, v in var.windows_virtual_machines : (
        v.edge_zone == null || (length(v.edge_zone) > 0)
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.windows_virtual_machines : (
        v.eviction_policy == null || (contains(["Deallocate", "Delete"], v.eviction_policy))
      )
    ])
    error_message = "must be one of: \"Deallocate\", \"Delete\""
  }
  validation {
    condition = alltrue([
      for k, v in var.windows_virtual_machines : (
        v.gallery_application == null || alltrue([for item in v.gallery_application : (can(regex("^(/[^/]+/[^/]+)+$", item.version_id)))])
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  validation {
    condition = alltrue([
      for k, v in var.windows_virtual_machines : (
        v.gallery_application == null || alltrue([for item in v.gallery_application : (item.order == null || (item.order >= 0 && item.order <= 2147483647))])
      )
    ])
    error_message = "must be between 0 and 2147483647"
  }
  validation {
    condition = alltrue([
      for k, v in var.windows_virtual_machines : (
        v.gallery_application == null || alltrue([for item in v.gallery_application : (item.tag == null || (length(item.tag) > 0))])
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.windows_virtual_machines : (
        v.identity == null || (contains(["UserAssigned", "SystemAssigned", "SystemAssigned, UserAssigned"], v.identity.type))
      )
    ])
    error_message = "must be one of: \"UserAssigned\", \"SystemAssigned\", \"SystemAssigned, UserAssigned\""
  }
  validation {
    condition = alltrue([
      for k, v in var.windows_virtual_machines : (
        v.identity == null || (v.identity.identity_ids == null || (alltrue([for x in v.identity.identity_ids : can(regex("^(/[^/]+/[^/]+)+$", x))])))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  validation {
    condition = alltrue([
      for k, v in var.windows_virtual_machines : (
        v.license_type == null || (contains(["None", "Windows_Client", "Windows_Server"], v.license_type))
      )
    ])
    error_message = "must be one of: \"None\", \"Windows_Client\", \"Windows_Server\""
  }
  validation {
    condition = alltrue([
      for k, v in var.windows_virtual_machines : (
        v.max_bid_price == null || (v.max_bid_price >= -1.0)
      )
    ])
    error_message = "must be at least -1.0"
  }
  validation {
    condition = alltrue([
      for k, v in var.windows_virtual_machines : (
        v.patch_mode == null || (contains(["AutomaticByOS", "AutomaticByPlatform", "Manual"], v.patch_mode))
      )
    ])
    error_message = "must be one of: \"AutomaticByOS\", \"AutomaticByPlatform\", \"Manual\""
  }
  validation {
    condition = alltrue([
      for k, v in var.windows_virtual_machines : (
        v.patch_assessment_mode == null || (contains(["AutomaticByPlatform", "ImageDefault"], v.patch_assessment_mode))
      )
    ])
    error_message = "must be one of: \"AutomaticByPlatform\", \"ImageDefault\""
  }
  validation {
    condition = alltrue([
      for k, v in var.windows_virtual_machines : (
        v.priority == null || (contains(["Regular", "Spot"], v.priority))
      )
    ])
    error_message = "must be one of: \"Regular\", \"Spot\""
  }
  validation {
    condition = alltrue([
      for k, v in var.windows_virtual_machines : (
        v.proximity_placement_group_id == null || (can(regex("^(/[^/]+/[^/]+)+$", v.proximity_placement_group_id)))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  validation {
    condition = alltrue([
      for k, v in var.windows_virtual_machines : (
        v.reboot_setting == null || (contains(["Always", "IfRequired", "Never"], v.reboot_setting))
      )
    ])
    error_message = "must be one of: \"Always\", \"IfRequired\", \"Never\""
  }
  validation {
    condition = alltrue([
      for k, v in var.windows_virtual_machines : (
        v.source_image_reference == null || (length(v.source_image_reference.publisher) > 0)
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.windows_virtual_machines : (
        v.source_image_reference == null || (length(v.source_image_reference.offer) > 0)
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.windows_virtual_machines : (
        v.source_image_reference == null || (length(v.source_image_reference.sku) > 0)
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.windows_virtual_machines : (
        v.source_image_reference == null || (length(v.source_image_reference.version) > 0)
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.windows_virtual_machines : (
        v.tags == null || (length(v.tags) <= 50)
      )
    ])
    error_message = "[from tags.Validate: invalid when len(value) > 50]"
  }
  validation {
    condition = alltrue([
      for k, v in var.windows_virtual_machines : (
        v.os_image_notification == null || (v.os_image_notification.timeout == null || (contains(["PT15M"], v.os_image_notification.timeout)))
      )
    ])
    error_message = "must be one of: \"PT15M\""
  }
  validation {
    condition = alltrue([
      for k, v in var.windows_virtual_machines : (
        v.virtual_machine_scale_set_id == null || (can(regex("^(/[^/]+/[^/]+)+$", v.virtual_machine_scale_set_id)))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  validation {
    condition = alltrue([
      for k, v in var.windows_virtual_machines : (
        v.platform_fault_domain == null || (v.platform_fault_domain >= -1)
      )
    ])
    error_message = "must be at least -1"
  }
  validation {
    condition = alltrue([
      for k, v in var.windows_virtual_machines : (
        v.user_data == null || (can(base64decode(v.user_data)))
      )
    ])
    error_message = "must be valid base64"
  }
  validation {
    condition = alltrue([
      for k, v in var.windows_virtual_machines : (
        v.winrm_listener == null || alltrue([for item in v.winrm_listener : (contains(["Http", "Https"], item.protocol))])
      )
    ])
    error_message = "must be one of: \"Http\", \"Https\""
  }
  validation {
    condition = alltrue([
      for k, v in var.windows_virtual_machines : (
        v.zone == null || (length(v.zone) > 0)
      )
    ])
    error_message = "must not be empty"
  }
  # Note: 22 additional provider-side validators are enforced at apply time but not mirrored as validation{} blocks here (bespoke or non-mechanically-translatable).
}

