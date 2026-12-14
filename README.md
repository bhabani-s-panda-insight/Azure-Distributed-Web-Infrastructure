# Azure Distributed Web Infrastructure

This Terraform project provisions a load-balanced Linux web infrastructure on Microsoft Azure in the Central US region using the AzureRM provider (`~> 5.16.0`). It uses an Azure Storage backend for remote state management with Azure AD authentication.

The infrastructure is organized into four reusable local Terraform modules, orchestrated through the root configuration:

- **Base Module:** Creates the Azure Resource Group (`lb-prac-rg`).
- **Network Module:** Provisions a Virtual Network (`10.0.0.0/16`), a web subnet (`10.0.1.0/24`), and an associated Network Security Group (NSG) with inbound rules for HTTP (port 80), restricted SSH (port 22), and Azure Load Balancer health probes.
- **Load Balancer Module:** Deploys a static public IP address and an Azure Load Balancer with a backend address pool, a TCP health probe on port 80, and an HTTP load-balancing rule.
- **Compute Module:** Deploys four Ubuntu 22.04 LTS virtual machines using the `Standard_B2als_v2` VM size. The VMs use SSH key-based authentication, system-assigned managed identities, and network interfaces connected to the Load Balancer's backend address pool.

The architecture provides a modular, scalable, and highly available foundation for hosting web workloads, with incoming traffic distributed across the four virtual machines through Azure Load Balancer.


