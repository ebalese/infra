# Terraform Infrastructure

Infrastructure as code for platform and application resources organized into reusable modules and deployable apps.

## Layout
- **terraform/modules/** reusable building blocks
  - `rg` resource groups
  - `vnet` virtual networks
  - `subnet` subnets
  - `private_dns` private DNS zones/links
  - `storage` storage accounts
  - `keyvault` key vaults
  - `postgres` PostgreSQL (servers/HA/restore patterns)
  - `webapp` application hosting (web app/service)
- **terraform/app/** deployable stacks composed from modules
  - `network/` core networking (rg, vnet, subnet, dns)
  - `platform/` platform shared services (kv, storage, etc.)
  - `lbsite/` app layer for LB site
  - `pg_basic_dev_server/`, `pg_basic_restore_dev_server/` dev DB patterns
  - `pg_secure_tst_server/`, `pg_secure_ha_tst_server/` secure/HA tst DBs

## Prerequisites
- Terraform CLI v1.5+
- Cloud credentials configured (CLI login or env vars)
- Remote backend accessible (recommended)

## Quick start
1) Choose an app folder under `terraform/app/<app>`
2) Provide variables (see Variables section)
3) Run:
```bash
terraform -chdir=terraform/app/<app> init
terraform -chdir=terraform/app/<app> validate
terraform -chdir=terraform/app/<app> plan -var-file=<env>.tfvars
terraform -chdir=terraform/app/<app> apply -var-file=<env>.tfvars
```

## Variables and environments
- Keep module inputs in each app's `variables.tf`
- Provide per-environment values via `*.tfvars` (e.g. `tst.tfvars`, `dev.tfvars`)
- Optionally use Terraform workspaces (`terraform workspace new/select <env>`) and include the workspace name in resource names/state keys

## State backend
- Each app should configure a remote backend (S3/Azure/GCS/Terraform Cloud) for locking and collaboration
- Backend config lives in the app folder; modules do not declare backends

## Using modules (example)
In `terraform/app/network/main.tf`:
```hcl
module "rg" {
  source = "../../modules/rg"
  name   = var.rg_name
  tags   = var.tags
}

module "vnet" {
  source              = "../../modules/vnet"
  name                = var.vnet_name
  address_space       = var.vnet_cidr
  resource_group_name = module.rg.name
}
```

## Apps overview
- **network/** foundational networking (rg, vnet, subnets, private DNS)
- **platform/** shared services (e.g., key vault, storage)
- **lbsite/** application layer wiring for LB site
- **pg_basic_dev_server/** simple PostgreSQL for dev
- **pg_basic_restore_dev_server/** dev PostgreSQL restored from backup
- **pg_secure_tst_server/** secure PostgreSQL for tst
- **pg_secure_ha_tst_server/** HA PostgreSQL for tst

## Modules overview
- **rg** create resource groups; outputs names/ids
- **vnet** create VNets and address spaces
- **subnet** manage subnets and delegations
- **private_dns** zones and links for private resolution
- **storage** storage accounts/containers
- **keyvault** key vault and secrets/policies
- **postgres** managed PostgreSQL patterns (size, HA, restore)
- **webapp** app hosting resources and configuration

## Common commands
```bash
terraform fmt -recursive
terraform -chdir=terraform/app/<app> init -upgrade
terraform -chdir=terraform/app/<app> validate
terraform -chdir=terraform/app/<app> plan -var-file=<env>.tfvars
terraform -chdir=terraform/app/<app> apply -var-file=<env>.tfvars
```

## Best practices
- Keep providers/backends in apps, not modules
- Version/pin providers and keep `required_version` in root
- Use tags/labels consistently (env, owner, cost-center)
- Mark sensitive variables and avoid logging secrets

## Troubleshooting
- Auth errors: verify CLI login/service principal permissions
- Locking/backends: ensure remote state/lock table is reachable
- Diffs on unchanged code: check tfvars and workspace selection

## Contributing
- Add module docs in `modules/<name>/README.md` with inputs/outputs/examples
- Keep apps minimal: composition and env values only