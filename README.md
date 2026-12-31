
# 🚀 Azure App Services Terraform Module

![Azure](https://img.shields.io/badge/Cloud-Microsoft%20Azure-0078D4?logo=microsoftazure&logoColor=white)
![Terraform](https://img.shields.io/badge/IaC-Terraform-7B42BC?logo=terraform&logoColor=white)
![React](https://img.shields.io/badge/Frontend-React-61DAFB?logo=react&logoColor=black)
![Python](https://img.shields.io/badge/Backend-Python%203.12-3776AB?logo=python&logoColor=white)
![Linux](https://img.shields.io/badge/OS-Linux-FCC624?logo=linux&logoColor=black)
![HTTPS](https://img.shields.io/badge/Security-HTTPS%20Enabled-success)
![Azure](https://img.shields.io/badge/Azure-App%20Services-0078D4?logo=microsoftazure&logoColor=white)
![Terraform](https://img.shields.io/badge/IaC-Terraform-7B42BC?logo=terraform&logoColor=white)
![Linux](https://img.shields.io/badge/OS-Linux-FCC624?logo=linux&logoColor=black)
![Windows](https://img.shields.io/badge/OS-Windows-0078D6?logo=windows&logoColor=white)

## 📌 Overview

This repository contains a reusable Terraform module to provision **Azure Linux and Windows App Services** using an existing Azure App Service Plan.

The module supports multiple App Services through `for_each`, allowing you to deploy and manage multiple applications using a single module.

### ✨ Key Features

- 🐧 Create Linux Web Apps using `azurerm_linux_web_app`.
- 🪟 Create Windows Web Apps using `azurerm_windows_web_app`.
- 🔁 Deploy multiple App Services using `for_each`.
- 🔗 Reuse existing Linux or Windows App Service Plans.
- ⚛️ Support Node.js application stack.
- 🐍 Support Python application stack.
- 💻 Support .NET, Java and PHP application stack configuration for Linux.
- 🔒 HTTPS-only configuration.
- 🛡️ Configurable public network access.
- 🔐 Minimum TLS version configuration.
- ⚡ HTTP/2 and Always On configuration.
- 🏷️ Custom resource tags.
- 📤 Outputs for App Service IDs and default hostnames.

## 🏗️ Architecture

```text
                 Azure Subscription
                         |
                   Resource Group
                         |
                Existing App Service Plan
                         |
                 Terraform Module
                   app_services
                         |
              +----------+----------+
              |                     |
              v                     v
        Linux Web Apps        Windows Web Apps
              |                     |
        Application Stack     Windows Web App
              |                     |
        +-----+------+              |
        |     |      |              |
      Node  Python  .NET          HTTPS
        |
      HTTPS
```

## 📂 Repository Structure

```text
app_services/
│
├── main.tf
├── data.tf
├── variable.tf
├── output.tf
├── README.md
└── .gitignore
```

| File | Description |
|---|---|
| `main.tf` | Creates Linux and Windows App Services. |
| `data.tf` | Reads existing App Service Plans and Resource Groups. |
| `variable.tf` | Defines App Service configuration variables. |
| `output.tf` | Exports App Service IDs and default hostnames. |

## 🔗 Module Source

Use this GitHub repository directly in your Terraform configuration.

```hcl
module "App_Service" {
  source = "git::https://github.com/SukhjiwanSinghAulakh/app_services.git"

  app_services = var.app_services
}
```

## ⚙️ Input Configuration

The module accepts a map of App Service configurations.

| Variable | Description |
|---|---|
| `name` | App Service name. |
| `resource_group_name` | Existing Resource Group name. |
| `location` | Azure deployment region. |
| `app_service_plan_name` | Existing App Service Plan name. |
| `os_type` | Linux or Windows. |
| `https_only` | Enable HTTPS-only access. |
| `public_network_access_enabled` | Enable or disable public network access. |
| `site_config` | Application and runtime configuration. |
| `app_settings` | Application environment settings. |
| `tags` | Resource tags. |

### 🐧 Linux App Service – React Frontend

```hcl
app_services = {

  frontend = {

    name                = "dev-react-frontend"
    resource_group_name = "dev-rg-india"
    location            = "West US 3"

    app_service_plan_name = "linux"

    os_type = "Linux"

    https_only                    = true
    public_network_access_enabled = false

    site_config = {

      always_on           = true
      minimum_tls_version = "1.2"
      http2_enabled       = true

      application_stack = {
        node_version = "22-lts"
      }
    }

    app_settings = {}

    tags = {
      environment = "dev"
      application = "frontend"
      technology  = "react"
    }
  }
}
```

### 🐍 Linux App Service – Python Backend

```hcl
app_services = {

  backend = {

    name                = "dev-python-backend"
    resource_group_name = "dev-rg-india"
    location            = "West US 3"

    app_service_plan_name = "linux"

    os_type = "Linux"

    https_only                    = true
    public_network_access_enabled = false

    site_config = {

      always_on           = true
      minimum_tls_version = "1.2"
      http2_enabled       = true

      application_stack = {
        python_version = "3.12"
      }
    }

    app_settings = {
      SCM_DO_BUILD_DURING_DEPLOYMENT = "true"
      WEBSITES_PORT                  = "8000"
    }

    tags = {
      environment = "dev"
      application = "backend"
      technology  = "python"
    }
  }
}
```

## 🔐 Security Configuration

| Security Feature | Configuration |
|---|---|
| HTTPS Only | Configurable |
| Minimum TLS | TLS 1.2 by default |
| Public Network Access | Disabled by default |
| Always On | Enabled by default |
| HTTP/2 | Enabled by default |
| Resource Tags | Customizable |

**Note:** When public network access is disabled, configure Private Endpoint, Private DNS and VNet connectivity if private application access is required.

## 📤 Module Outputs

### Linux App Service IDs

```hcl
module.App_Service.linux_app_service_ids
```

### Linux App Service Hostnames

```hcl
module.App_Service.linux_app_service_default_hostnames
```

### Windows App Service IDs

```hcl
module.App_Service.windows_app_service_ids
```

### Windows App Service Hostnames

```hcl
module.App_Service.windows_app_service_default_hostnames
```

## 📋 Prerequisites

Before using this module:

- ☁️ Active Azure Subscription.
- 🔑 Azure CLI installed and authenticated.
- 🏗️ Terraform installed.
- 📦 Existing Azure Resource Group.
- 🌐 Existing App Service Plan.
- 🔐 Appropriate Azure permissions to create Web Apps and read existing resources.

**Important:** The App Service Plan must be compatible with the Web App's operating system and deployment region.

## 🚀 Deployment Steps

### 1️⃣ Azure Login

```powershell
az login
```

### 2️⃣ Select Subscription

```powershell
az account set --subscription "<SUBSCRIPTION_ID>"
```

### 3️⃣ Initialize Terraform

```powershell
terraform init
```

### 4️⃣ Format Terraform Files

```powershell
terraform fmt -recursive
```

### 5️⃣ Validate Configuration

```powershell
terraform validate
```

### 6️⃣ Review Deployment Plan

```powershell
terraform plan
```

### 7️⃣ Deploy App Services

```powershell
terraform apply
```

## 🔍 Verify Deployment

List deployed Web Apps:

```powershell
az webapp list -o table
```

Check a specific App Service:

```powershell
az webapp show `
  --resource-group "<RESOURCE_GROUP_NAME>" `
  --name "<APP_SERVICE_NAME>" `
  --output table
```

## 🧹 Resource Management

To review resources that Terraform would destroy:

```powershell
terraform plan -destroy
```

To destroy resources managed by the current Terraform configuration:

```powershell
terraform destroy
```

⚠️ Always review the Terraform plan before applying destructive changes.

## 👨‍💻 Author

**Sukhjiwan Singh**

Senior DevSecOps Engineer | Azure Cloud | Terraform | Kubernetes | CI/CD

🔗 [LinkedIn](https://www.linkedin.com/in/sukhjiwansingh/)

---

⭐ If you find this Terraform module useful, please give the repository a star!
