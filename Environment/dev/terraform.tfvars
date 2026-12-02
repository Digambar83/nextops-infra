config = {
  rg1 = {
    name     = "rg-nextops-ci-dev"
    location = "centralindia"
  }
}
postgressql = {
  psql = {
    name                = "postgress-server"
    resource_group_name = "rg-nextops-ci-dev"
    location            = "centralindia"
    firewallname        = "allowfirewallrule"

  }

}
webapp = {
  webapp1 = {
    spname              = "nextops-webapp-sn"
    resource_group_name = "rg-nextops-ci-dev"
    location            = "centralindia"
    name                = "backend-webapp"
    app_command_line    = "python -m uvicorn main:app --host 0.0.0.0 --port 8000"
    python_version      = "3.12"

  }
  webapp2 = {
    spname              = "nextops-webapp-sn"
    resource_group_name = "rg-nextops-ci-dev"
    location            = "centralindia"
    name                = "frontend-webapp"
    app_command_line    = "pm2 serve /home/site/wwwroot --no-daemon --spa"
    node_version        = "24-lts"
  }

}
vnet = {
  spokevnet1 = {
    name                = "nextops-spokevnet1"
    resource_group_name = "rg-nextops-ci-dev"
    location            = "centralindia"
    address_space       = ["10.143.0.0/16"]
  }

}
subnet = {
  subnet1 = {
    name                 = "frontendsubnet"
    resource_group_name  = "rg-nextops-ci-dev"
    virtual_network_name = "nextops-spokevnet1"
    vnetkey = "spokevnet1"
    address_prefixes     = ["10.143.1.0/24"]
  }
  subnet2 = {
    name                 = "backendsubnet"
    resource_group_name  = "rg-nextops-ci-dev"
    virtual_network_name = "nextops-spokevnet1"
    vnetkey = "spokevnet1"
    address_prefixes     = ["10.143.1.0/24"]
  }
}





vms = {
  vm1 = {
    vnetname            = "vnet-nextops-ci"
    resource_group_name = "rg-nextops-ci-dev"
    location            = "centralindia"
    subnetname          = "frontendsubnet"
    pipname             = "pip1"
    nicname             = "nic1"
    name                = "forntendvm-nextops"
    size                = "Standard_D2s_v5"
    virtual_network_name = "nextops-spokevnet1"

  }
  vm2 = {
    vnetname            = "vnet-nextops-ci"
    resource_group_name = "rg-nextops-ci-dev"
    location            = "centralindia"
    subnetname          = "backendsubnet"
    pipname             = "pip2"
    nicname             = "nic2"
    name                = "backendvm-nextops"
    size                = "Standard_D2s_v5"
    virtual_network_name = "nextops-spokevnet1"

  }
}