# Terraform Assignment 1 – CCGC 5502

This project provisions Azure infrastructure using Terraform with a modular architecture.

## Resources Deployed
- Resource Group
- Virtual Network and Subnet
- Network Security Group with inbound rules
- 3 Linux Virtual Machines (for_each)
- 1 Windows Virtual Machine (count)
- Load Balancer
- Data Disks
- Storage Account
- Log Analytics Workspace
- Recovery Services Vault
- PostgreSQL Flexible Server Database
- Remote Backend (Azure Storage)

## Terraform Commands Used

terraform init  
terraform validate  
terraform apply --auto-approve  
terraform state list | nl  
terraform output

Total resources provisioned: **48**

## Author
Muskaan  
CCGC 5502 – Automation
