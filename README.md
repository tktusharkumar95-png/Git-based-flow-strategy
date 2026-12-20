# Git-based-flow-strategy

Terraform configuration for deploying one Linux VM in each of the Dev, QA, and
Prod environments.

## Layout

- `Modules/azurerm_resource_group`: creates the environment resource group.
- `Modules/azurerm_vnet`: creates the environment virtual network.
- `Modules/azurerm_subnet`: creates a subnet in that virtual network.
- `Modules/azurerm_network_interface`: looks up the subnet with
  `data "azurerm_subnet"` and creates a NIC attached to it.
- `Modules/Azurerm_vm`: looks up the NIC with
  `data "azurerm_network_interface"` and creates the Linux VM.
- `Environment/Dev`, `Environment/QA`, and `Environment/Prod`: independent
  Terraform roots, state files, and provider configurations.

Each environment creates its own resource group, VNet, subnet, NIC, and VM.
The NIC module looks up the subnet ID, and the VM module looks up the NIC ID;
both use data sources rather than hard-coded IDs. Explicit module dependencies
ensure each lookup waits until its target resource is created. Azure
authentication is provided by Azure CLI or the AzureRM provider's supported
environment variables. The subscription ID is not a Terraform variable; set
`ARM_SUBSCRIPTION_ID` in the shell for AzureRM provider v4.
The variables are kept to required string inputs; the Linux username, Ubuntu
image, dynamic NIC addressing, and standard OS disk are set in the modules.
Each resource module accepts one keyed map (`rgs`, `vnets`, `subnets`, `nics`,
or `vms`) and uses `for_each`. The environment roots currently pass one item
with the key `main`; add more keyed items to create more of that resource.

## Configure and deploy

Each environment folder contains a `terraform.tfvars` file. These files use
standard Terraform variable assignments whose values are maps; they are not
Terraform `resource` blocks. The environment root passes each map to its
matching module. For example:

```hcl
rgs = {
  main = {
    name     = "rg-gfs-dev-krc-001"
    location = "koreacentral"
  }
}

vnets = {
  main = {
    name                = "vnet-gfs-dev-krc-001"
    address_space       = "10.10.0.0/16"
    location            = "koreacentral"
    resource_group_name = "rg-gfs-dev-krc-001"
  }
}
```

The environment files also define `subnets`, `nics`, and `vms` maps. Set the
VM password using the sensitive `TF_VAR_admin_password` environment variable;
do not store it in a `.tfvars` file. The three environments use different,
non-overlapping VNet address spaces. The VM module runs an Azure Custom Script
extension after each Linux VM is created to install and enable Nginx. A pipeline
that runs `terraform apply` will therefore trigger the installation.

Authenticate to Azure and set the subscription outside the tfvars file:

```sh
az login
export ARM_SUBSCRIPTION_ID="<your-subscription-id>"
```

Then run from the environment directory:

```sh
terraform init
terraform validate
terraform plan -var-file=terraform.tfvars
terraform apply -var-file=terraform.tfvars
```

Run those commands separately in each environment directory. Each directory
has its own Terraform state, so deployments and lifecycle operations remain
independent. Review the plan before applying, especially for Prod. Do not put
private SSH keys in Terraform files or source control.
