# Terraform – Private EC2 with ALB, NAT Gateway & Strapi

## 📌 Overview
This project demonstrates deploying a **production-style AWS infrastructure** using **Terraform**.  
The setup provisions a **private EC2 instance** inside a **custom VPC**, runs a **Dockerized Strapi application**, and exposes it securely via an **Application Load Balancer (ALB)**.

All infrastructure is managed using **Infrastructure as Code (IaC)** and environment-specific values are handled using **tfvars**.

---

## 🏗️ Architecture

- Custom VPC
- Public & Private Subnets
- Internet Gateway
- NAT Gateway for outbound internet access
- Private EC2 instance (no public IP)
- Application Load Balancer in public subnet
- Security Groups for controlled access
- Dockerized Strapi application via user_data

---
Documentation reviewed and updated via feature branch.

