# Storage Module

This module creates an Azure Storage Account and Container, primarily intended for storing Terraform state files but can be used for other storage needs as well.

## Usage

```hcl
module "storage" {
  source = "../../modules/storage"

  resource_group_name = "my-resource-group"
  location           = "westeurope"
  storage_account_name = "mytfstatestorage"
  container_name     = "tfstate"
  
  tags = {
    environment = "production"
    managed_by  = "terraform"
  }
}
```

## Requirements

- Terraform 1.0.0 or newer
- Azure Provider 3.0.0 or newer

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| resource_group_name | The name of the resource group | `string` | n/a | yes |
| location | The Azure region | `string` | n/a | yes |
| storage_account_name | The name of the storage account | `string` | n/a | yes |
| container_name | The name of the container for state files | `string` | `"tfstate"` | no |
| account_tier | The tier of the storage account | `string` | `"Standard"` | no |
| account_replication_type | The type of replication to use for the storage account | `string` | `"LRS"` | no |
| tags | A mapping of tags to assign to the resources | `map(string)` | `{}` | no |
| network_rules | Network rules for the storage account | `object` | `null` | no |

## Outputs

| Name | Description |
|------|-------------|
| storage_account_name | The name of the storage account |
| storage_account_id | The ID of the storage account |
| primary_access_key | The primary access key for the storage account |
| secondary_access_key | The secondary access key for the storage account |
| container_name | The name of the container |
| container_id | The ID of the container |

## Security

- Storage account is created with infrastructure encryption enabled
- Blob soft delete is enabled with 30 days retention
- Container access is set to private by default
- Minimum TLS version is set to 1.2
