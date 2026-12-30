variable "app_services" {
  description = "Linux and Windows App Service configuration"

  type = map(object({

    name                = string
    resource_group_name = string
    location            = string

    app_service_plan_name = string

    os_type = string

    https_only = optional(bool, true)

    public_network_access_enabled = optional(bool, false)

    site_config = optional(object({

      always_on = optional(bool, true)

      minimum_tls_version = optional(string, "1.2")

      http2_enabled = optional(bool, true)

      application_stack = optional(object({

        python_version = optional(string)
        node_version   = optional(string)
        dotnet_version = optional(string)
        java_version   = optional(string)
        php_version    = optional(string)

      }), {})

    }), {})

    app_settings = optional(map(string), {})

    tags = optional(map(string), {})

  }))
}