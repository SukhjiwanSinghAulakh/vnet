# Virtual Network (VNet) Terraform Module

<p align="center">
  <img src="https://img.shields.io/badge/Terraform-%3E%3D1.5-7B42BC?logo=terraform&logoColor=white" alt="Terraform">
  <img src="https://img.shields.io/badge/Azure-AzureRM-0078D4?logo=microsoftazure&logoColor=white" alt="Azure">
</p>

A reusable Terraform module to create one or multiple Azure Virtual Networks using an environment-based naming convention.

## Features

- Create multiple Azure Virtual Networks using `for_each`.
- Environment-based VNet naming.
- Supports Dev, UAT, and Prod environments.
- Configurable address spaces.
- Optional DNS servers.
- Optional BGP community and edge zone.
- Optional resource tags.
- Configurable resource timeouts.

## Naming Convention

All Virtual Networks follow this naming pattern:

```text
<environment>-vnet-<resource-name>
```

| Environment | Resource Name | Generated VNet Name |
|---|---|---|
| Dev | frontend | dev-vnet-frontend |
| Dev | backend | dev-vnet-backend |
| UAT | frontend | uat-vnet-frontend |
| UAT | backend | uat-vnet-backend |
| Prod | frontend | prod-vnet-frontend |
| Prod | backend | prod-vnet-backend |

Change only the `environment` variable to generate names for another environment.

## Requirements

- Terraform >= 1.5.0
- AzureRM Provider >= 4.0
- Authenticated Azure account or service principal.

## Inputs

| Name | Type | Required | Description |
|---|---|---:|---|
| `environment` | `string` | Yes | Deployment environment: `dev`, `uat`, or `prod` |
| `virtual_networks` | `map(object)` | Yes | Virtual Network configurations |
| `name` | `string` | Yes | VNet name suffix, e.g. `frontend` |
| `resource_group_name` | `string` | Yes | Existing Azure Resource Group name |
| `location` | `string` | Yes | Azure region |
| `address_space` | `list(string)` | Yes | VNet address ranges |
| `dns_servers` | `list(string)` | No | Custom DNS server IPs; defaults to `[]` |
| `bgp_community` | `string` | No | BGP community |
| `edge_zone` | `string` | No | Azure edge zone |
| `flow_timeout_in_minutes` | `number` | No | Flow timeout |
| `tags` | `map(string)` | No | Resource tags; defaults to `{}` |
| `timeouts` | `object` | No | Resource operation timeouts |

## Example Input

### variables.tf

```hcl
variable "environment" {
  description = "Deployment environment"
  type        = string

  validation {
    condition     = contains(["dev", "uat", "prod"], lower(var.environment))
    error_message = "Environment must be dev, uat, or prod."
  }
}
```

### terraform.tfvars

```hcl
environment = "dev"

virtual_networks = {
  frontend = {
    name                = "frontend"
    resource_group_name = "dev-rg-frontend"
    location            = "East US"
    address_space       = ["10.0.0.0/16"]

    tags = {
      Project     = "Azure-Terraform"
      Environment = "Dev"
    }
  }

  backend = {
    name                = "backend"
    resource_group_name = "dev-rg-backend"
    location            = "East US"
    address_space       = ["10.1.0.0/16"]

    tags = {
      Project     = "Azure-Terraform"
      Environment = "Dev"
    }
  }
}
```

**Generated Virtual Networks:**

```text
dev-vnet-frontend
dev-vnet-backend
```

## Root Module Call

### Local Module

```hcl
module "virtual_network" {
  source = "../../modules/vnet"

  environment       = var.environment
  virtual_networks  = var.virtual_networks
}
```

### GitHub Module

```hcl
module "virtual_network" {
  source = "git::https://github.com/<your-username>/<your-vnet-repository>.git?ref=main"

  environment      = var.environment
  virtual_networks = var.virtual_networks
}
```

## Terraform Commands

```bash
terraform init
terraform init -upgrade

terraform fmt -recursive
terraform validate

terraform plan
terraform apply
```

## Important Notes

- The module automatically generates VNet names using the selected environment.
- Provide only the resource name suffix in `name`; do not add the environment or `vnet` prefix.
- The Resource Group must exist before creating the VNet.
- The `resource_group_name` must match the actual Azure Resource Group name.
- Changing a VNet name can cause Terraform to replace the existing VNet.
- Always review `terraform plan` before applying changes.
- Use separate Terraform state files or backend keys for Dev, UAT, and Prod.

## Author

**GitHub:** [Sukhjiwan Singh](https://github.com/SukhjiwanSinghAulakh)
