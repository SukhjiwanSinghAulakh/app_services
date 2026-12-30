output "linux_app_service_ids" {
  value = {
    for key, app in azurerm_linux_web_app.linux :
    key => app.id
  }
}

output "linux_app_service_default_hostnames" {
  value = {
    for key, app in azurerm_linux_web_app.linux :
    key => app.default_hostname
  }
}

output "windows_app_service_ids" {
  value = {
    for key, app in azurerm_windows_web_app.windows :
    key => app.id
  }
}

output "windows_app_service_default_hostnames" {
  value = {
    for key, app in azurerm_windows_web_app.windows :
    key => app.default_hostname
  }
}