# Automate AWS Infra - "GreenHarvest" Deployment

This project automates the provisioning of a secure AWS infrastructure and the deployment of a Dockerized application using **Terraform**.

##  Project Objective

The goal of this project is to create a fully functional, automated "Infrastructure as Code" (IaC) pipeline that:
1.  **Sets up a network**: Creates a custom VPC with a public subnet and an Internet Gateway.
2.  **Configures Routing**: Defines route tables to allow internet access to the public subnet.
3.  **Security**: Implements a Security Group to control inbound and outbound traffic.
4.  **Compute**: Provisions an EC2 instance (Ubuntu) that automatically installs Docker and runs a web application container.
5.  **Application Deployment**: Deploys the "GreenHarvest" Nginx application on port 80 using `user_data` scripts.

##  Architecture

The infrastructure consists of the following components:

-   **VPC**: A dedicated Virtual Private Cloud for network isolation.
-   **Public Subnet**: A subnet accessible from the internet.
-   **Internet Gateway (IGW)**: Provides connectivity between the VPC and the internet.
-   **Route Table**: Directs internet-bound traffic through the IGW.
-   **Security Group**: Acts as a firewall, typically allowing HTTP (80) and SSH (22) traffic.
-   **EC2 Instance**: An Ubuntu-based virtual machine running the application.

##  Getting Started

### Prerequisites

-   [Terraform](https://developer.hashicorp.com/terraform/downloads) installed.
-   AWS CLI configured with appropriate credentials.
-   An existing SSH Key Pair in your AWS account.

### Usage

1.  **Initialize Terraform**:
    ```bash
    terraform init
    ```

2.  **Review the Plan**:
    ```bash
    terraform plan
    ```

3.  **Apply Changes**:
    ```bash
    terraform apply -auto-approve
    ```

4.  **Access the Application**:
    Once the EC2 instance is running and the `user_data` script completes (this may take a few minutes), you can access the application by navigating to the EC2 instance's Public IP address in your browser.

##  Repository Structure

```text
.
├── main.tf              # Main entry point for Terraform
├── variables.tf         # Input variable definitions
├── outputs.tf           # Output values (e.g., Public IP)
├── terraform.tf         # Terraform configuration (provider version, etc.)
├── DockerFile           # Docker configuration for the application
├── modules/             # Modularized infrastructure components
│   ├── ec2/             # EC2 instance and user_data setup
│   ├── vpc/             # VPC creation
│   ├── subnet/          # Subnet configuration
│   └── ...              # Other network modules
└── README.md            # This file
```

##  Built With

-   **Terraform**: For Infrastructure as Code.
-   **AWS**: Cloud provider.
-   **Docker**: For containerized application deployment.
-   **Nginx**: Web server serving the GreenHarvest application.
