# Virtual Network (VNet) Module

<p align="center">
  <a href="https://github.com/">
    <img src="https://img.shields.io/badge/GitHub-View%20Repository-181717?logo=github&logoColor=white" alt="GitHub repository">
  </a>
  <img src="https://img.shields.io/badge/Terraform-%3E%3D1.5-7B42BC?logo=terraform&logoColor=white" alt="Terraform">
  <img src="https://img.shields.io/badge/Azure-AzureRM-0078D4?logo=microsoftazure&logoColor=white" alt="Azure">
</p>


Reusable Terraform module to create multiple Azure Virtual Networks.

## Inputs

| Name | Type | Required | Description |
|---|---|---:|---|
| `virtual_networks` | `map(object)` | Yes | Map of VNet configurations |
| `name` | `string` | Yes | VNet name |
| `resource_group_name` | `string` | Yes | Existing Resource Group name |
| `location` | `string` | Yes | Azure region |
| `address_space` | `list(string)` | Yes | VNet CIDR address ranges |
| `dns_servers` | `list(string)` | No | Custom DNS server IPs; default `[]` |
| `bgp_community` | `string` | No | BGP community |
| `edge_zone` | `string` | No | Azure Edge Zone |
| `flow_timeout_in_minutes` | `number` | No | TCP flow timeout |
| `tags` | `map(string)` | No | Resource tags; default `{}` |
| `timeouts` | `object` | No | Create/read/update/delete timeouts |

## Example input

```hcl
virtual_networks = {{
  dev = {{
    name                = "vnet-dev"
    resource_group_name = "rg-dev"
    location            = "East US"
    address_space       = ["10.0.0.0/16"]
  }}

  prod = {{
    name                = "vnet-prod"
    resource_group_name = "rg-prod"
    location            = "East US"
    address_space       = ["10.1.0.0/16"]
    dns_servers         = ["10.1.0.4"]
  }}
}}
```

## Root module call

```hcl
module "vnet" {{
  source           = "../../modules/vnet" (or)   source= "git::https://github.com/SukhjiwanSinghAulakh/vnet.git"
  virtual_networks = var.virtual_networks
  depends_on       = [module.resource_group]
}}
```

## Input explanation

- `address_space` defines the private IP range available to the VNet.
- `dns_servers` is optional; when omitted, Azure-provided DNS is used.
- `timeouts` controls how long Terraform waits for provider operations.
- The Resource Group must exist before VNet creation.

## Run

```bash
terraform init (or) terraform init -upgrade
terraform fmt -recursive
terraform validate
terraform plan
terraform apply
```
