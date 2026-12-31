# 🚀 Azure Linux App Services – React Frontend & Python Backend

![Azure](https://img.shields.io/badge/Cloud-Microsoft%20Azure-0078D4?logo=microsoftazure&logoColor=white)
![Terraform](https://img.shields.io/badge/IaC-Terraform-7B42BC?logo=terraform&logoColor=white)
![React](https://img.shields.io/badge/Frontend-React-61DAFB?logo=react&logoColor=black)
![Python](https://img.shields.io/badge/Backend-Python%203.12-3776AB?logo=python&logoColor=white)
![Linux](https://img.shields.io/badge/OS-Linux-FCC624?logo=linux&logoColor=black)
![HTTPS](https://img.shields.io/badge/Security-HTTPS%20Enabled-success)

## 📌 Overview

This Terraform configuration deploys two Azure Linux Web Apps using an **existing Linux App Service Plan**.

- ⚛️ **React Frontend:** Hosts the React application using Node.js 22 LTS.
- 🐍 **Python Backend:** Hosts the Python application using Python 3.12.
- 🔗 **Shared App Service Plan:** Both applications use the existing Linux App Service Plan named `linux`.
- 🔒 **Security:** HTTPS-only access, TLS 1.2 minimum, HTTP/2 enabled, and public network access disabled.

## 🏗️ Architecture

```text
                 Azure Cloud
                      |
              Resource Group
                dev-rg-india
                      |
          Existing Linux App Service Plan
                   (linux)
                      |
              +-------+-------+
              |               |
              v               v
       React Frontend    Python Backend
       dev-react-        dev-python-
       frontend          backend
              |               |
          Node.js 22       Python 3.12
              |               |
              +-------+-------+
                      |
              HTTPS / TLS 1.2
                      
       Public Network Access: Disabled
```

## ⚙️ Application Configuration

| Configuration | React Frontend | Python Backend |
|---|---|---|
| App Service Name | `dev-react-frontend` | `dev-python-backend` |
| Resource Group | `dev-rg-india` | `dev-rg-india` |
| Location | West US 3 | West US 3 |
| OS | Linux | Linux |
| App Service Plan | Existing `linux` | Existing `linux` |
| Runtime | Node.js 22 LTS | Python 3.12 |
| HTTPS Only | Enabled | Enabled |
| Public Network Access | Disabled | Disabled |
| Minimum TLS | 1.2 | 1.2 |
| HTTP/2 | Enabled | Enabled |
| Always On | Enabled | Enabled |

## 🔐 Security Features

- 🔒 HTTPS-only communication.
- 🛡️ Minimum TLS version 1.2.
- 🚫 Public network access disabled on both Web Apps.
- ⚡ HTTP/2 enabled.
- 🔄 Always On enabled.
- 🏷️ Environment and application-specific resource tags.

**Note:** Since public network access is disabled, applications require an appropriate private connectivity solution, such as Private Endpoint, Private DNS, and VNet connectivity, for private access.

## 📂 Terraform Configuration

The configuration uses the existing App Service Plan instead of creating a new plan.

```hcl
app_services = {

  frontend = {
    name                = "dev-react-frontend"
    resource_group_name = "dev-rg-india"
    location            = "West US 3"

    app_service_plan_name = "linux"
    os_type               = "Linux"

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

  backend = {
    name                = "dev-python-backend"
    resource_group_name = "dev-rg-india"
    location            = "West US 3"

    app_service_plan_name = "linux"
    os_type               = "Linux"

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

## 📋 Prerequisites

Before deployment, ensure the following:

- ☁️ Active Azure Subscription.
- 🔑 Azure CLI installed and authenticated.
- 🏗️ Terraform installed.
- 📦 Existing Resource Group: `dev-rg-india`.
- 🐧 Existing Linux App Service Plan: `linux`.
- 🌐 Existing App Service Plan must be in the same region as the Web Apps.

## 🚀 Deployment Steps

### 1️⃣ Login to Azure

```powershell
az login
```

### 2️⃣ Select Azure Subscription

```powershell
az account set --subscription "<SUBSCRIPTION_ID>"
```

### 3️⃣ Initialize Terraform

```powershell
terraform init
```

### 4️⃣ Validate Configuration

```powershell
terraform validate
```

### 5️⃣ Format Terraform Files

```powershell
terraform fmt -recursive
```

### 6️⃣ Review Terraform Plan

```powershell
terraform plan
```

### 7️⃣ Deploy Azure App Services

```powershell
terraform apply
```

Review the execution plan before approving deployment.

## 📦 Expected Resources

| Resource | Name | Action |
|---|---|---|
| Linux Web App | `dev-react-frontend` | Create |
| Linux Web App | `dev-python-backend` | Create |
| Linux App Service Plan | `linux` | Reuse existing |

**Important:** This configuration is intended to reuse the existing App Service Plan. It does not create a new App Service Plan.

## 🔍 Verification

Check deployed Web Apps:

```powershell
az webapp list `
  --resource-group dev-rg-india `
  --output table
```

Check frontend configuration:

```powershell
az webapp show `
  --resource-group dev-rg-india `
  --name dev-react-frontend `
  --query "{Name:name,State:state,Host:defaultHostName,PublicAccess:publicNetworkAccess}" `
  --output json
```

Check backend configuration:

```powershell
az webapp show `
  --resource-group dev-rg-india `
  --name dev-python-backend `
  --query "{Name:name,State:state,Host:defaultHostName,PublicAccess:publicNetworkAccess}" `
  --output json
```

## 🧹 Destroy Resources

⚠️ Terraform destroy removes resources managed by the current Terraform configuration. Review the plan carefully before proceeding.

```powershell
terraform plan -destroy
```

```powershell
terraform destroy
```

## 👨‍💻 Author

**Sukhjiwan Singh**

Senior DevSecOps Engineer | Azure Cloud | Terraform | Kubernetes | CI/CD

🔗 [LinkedIn](https://www.linkedin.com/in/sukhjiwansingh/)

---

⭐ If you find this repository useful, don't forget to give it a star!
