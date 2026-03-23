# AWS EKS Infrastructure Provisioning with Terraform 

This repository contains the **Infrastructure as Code (IaC)** required to provision a production-ready Kubernetes cluster (Amazon EKS) and its underlying network architecture using Terraform.

## Architecture Overview

Security and high availability are the core focuses of this design:
- **VPC & Subnets:** Created a custom VPC with 2 Public Subnets and 2 Private Subnets across multiple Availability Zones.
- **Security:** EKS Worker Nodes are deployed strictly in **Private Subnets**. They have no direct internet access.
- **NAT Gateway:** Outbound internet traffic for worker nodes is securely routed through a NAT Gateway in the public subnet.
- **Load Balancing Ready:** Subnets are properly tagged (`kubernetes.io/role/elb`) for seamless integration with AWS Application Load Balancers and NGINX Ingress Controller.

## Tech Stack
- **Cloud Provider:** AWS
- **IaC Tool:** Terraform
- **Orchestrator:** Amazon EKS (Kubernetes)

## How to Use

1. **Initialize Terraform:**
   ```bash
   terraform init