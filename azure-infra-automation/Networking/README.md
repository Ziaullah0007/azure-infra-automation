## Azure Hub VNet — Networking Module

Provisions a hub VNet with 3 subnets using Terraform.

### Architecture
- VNet: 10.0.0.0/16
- snet-management: 10.0.1.0/24
- snet-apps: 10.0.2.0/24
- snet-data: 10.0.3.0/24

### Why hub-spoke?
Hub VNet acts as the central connectivity point.
Spoke VNets (added in Day 3) peer to the hub —
this gives centralised control over routing and security.

### Deploy
terraform init && terraform apply
