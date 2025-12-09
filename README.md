# Terraform EC2 Infrastructure-as-Code Demo

This mini project showcases how to use **Terraform** to define cloud infrastructure on **AWS** using code instead of manual configuration.

## 🎯 Objective

- Demonstrate knowledge of **cloud platforms (AWS)**.
- Showcase **Infrastructure as Code (IaC)** using **Terraform**.
- Define a simple yet realistic setup: an **EC2 instance** and a **security group**.

## 🧱 What This Configuration Does

- Configures the **AWS provider** and region.
- Creates a **security group**:
  - Allows **SSH (port 22)** from anywhere.
  - Allows **HTTP (port 80)** from anywhere.
- Creates an **EC2 instance**:
  - Uses an Amazon Linux 2 AMI.
  - Uses instance type `t2.micro`.
  - Associates the custom security group.
  - Attaches a key pair for SSH access.
- Outputs:
  - EC2 **instance ID**
  - EC2 **public IP**
  - **Security group ID**

## 🧩 Files

- `main.tf` – Provider, security group, EC2 instance.
- `variables.tf` – Input variables like region, instance type, AMI, key name.
- `outputs.tf` – Outputs such as public IP and instance ID.
- `README.md` – Project explanation and usage.

## 🚀 How to Use

> Note: Applying this configuration requires an AWS account and credentials.
> For interview/demo purposes, it is enough to show the **code** and run `terraform validate` or `terraform plan`.

### 1. Install Terraform

Download from the official Terraform website and ensure `terraform` is in your PATH.

```bash
terraform -version
