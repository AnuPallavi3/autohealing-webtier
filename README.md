# Auto-Healing Web Tier Infrastructure (Terraform)

This project provisions a modular, auto-healing web tier on Microsoft Azure using Terraform. It demonstrates infrastructure-as-code best practices, including modular design, tagging governance, and simulated outputs for interview and documentation purposes.

> **Note:** This project is designed for demonstration and interview purposes. No resources are provisioned due to lack of cloud access. All outputs are simulated.

---

## Modules Overview

The infrastructure is split into reusable modules:

- **Networking**: Virtual network, subnet, NSG, and public IP
- **Load Balancer**: Azure Standard Load Balancer with backend pool
- **Compute**: Linux VM Scale Set (VMSS) integrated with LB backend pool

---

---

## 🔧 Variables

Defined in 'variables.tf' and populated via 'terraform.tfvars':

| Variable             | Example Value           | Description                          |
|----------------------|-------------------------|--------------------------------------|
| 'location'           | 'Australia-East'        | Azure region                         |
| 'resource_group_name'| 'rg-webtier'            | Resource group name                  |
| 'vnet_name'          | 'selfheal-vnet'         | Virtual network name                 |
| 'subnet_name'        | 'webtier-subnet'        | Subnet name                          |
| 'nsg_name'           | 'webtier-nsg'           | NSG name                             |
| 'public_ip_name'     | 'selfheal-public-ip'    | Public IP name                       |
| 'lb_name'            | 'selfheal-lb'           | Load Balancer name                   |
| 'vmss_name'          | 'selfheal-vmss'         | VM Scale Set name                    |
| 'vm_size'            | 'Standard_B1S'          | VM size                              |
| 'instance_count'     | '2'                     | Number of VMSS instances             |
| 'admin_username'     | 'azureuser'             | Admin username for VMSS              |
| 'tags'               | 'map(string)'           | Metadata tags for governance         |

---

## Outputs

Defined in 'outputs.tf':

- 'vmss_id': Simulated ID of the VM Scale Set
- 'public_ip': Simulated public IP address

---

##  Simulated Plan Output

See ['plan-output.txt'](./plan-output.txt) for a mock Terraform plan showing intended resource creation.

---

## How to Use (Simulation Mode)

1. Clone the repo  
2. Review 'terraform.tfvars' for configuration  
3. Run 'terraform init' (optional if Terraform is installed)  
4. Review 'plan-output.txt' for simulated provisioning intent  
5. Use this project in interviews or documentation to showcase modular design and infrastructure understanding

---

## 🧠 Author Notes

This project was built by **AnuPallavi**, a Cloud Infrastructure Engineer focused on automation, reliability, and scalable design. It reflects a methodical approach to infrastructure scaffolding, even under constraints.

---

## 📌 License

This project is for educational and demonstration purposes only.
