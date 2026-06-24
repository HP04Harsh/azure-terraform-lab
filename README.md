Azure Terraform Lab
===================

A production-ready collection of modular Terraform configurations for automating and deploying scalable infrastructure on Microsoft Azure.

🚀 Overview
-----------

This repository provides modular, reusable Terraform code to help you provision Azure services efficiently. Whether you are learning Infrastructure as Code (IaC) or building a production environment, these templates follow best practices for Azure resource management.

📁 Key Components
-----------------

The repository is organized by service, including:

*   **Networking:** 4-Tier-Vnet, Load\_balacer, Private\_DnsZone, Public\_DnsZone
    
*   **Compute:** Linux\_Machine, VMSS (Virtual Machine Scale Sets)
    
*   **Security:** Bastion\_Service
    
*   **Storage:** Storage\_Account, Static\_website
    
*   **Database:** MySQLServer
    
*   **Operations:** Remote\_State, terraform-ci-cd.yaml (GitHub Actions)
    

🛠 Prerequisites
----------------

*   [Terraform](https://www.terraform.io/) installed.
    
*   [Azure CLI](https://learn.microsoft.com/en-us/cli/azure/install-azure-cli) installed and authenticated.
    

🚀 Quick Start
--------------
```
1.  git clone https://github.com/HP04Harsh/azure-terraform-lab.git
    
2.  cd azure-terraform-lab/Linux\_Machine
    
3.  terraform initterraform planterraform apply
``` 

📝 License
----------

This project is licensed under the MIT License.
