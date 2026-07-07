# output.tf (Simplified)

output "resource_groups" {
  description = "All created resource groups"
  value = {
    for key, rg in azurerm_resource_group.rg : key => {
      name     = rg.name
      id       = rg.id
      location = rg.location
    }
  }
}
