# 3-Tier-Infrastructure-Deployment-Using-Terraform-Modules

## 📌 Project Overview
This project demonstrates the design and deployment of a secure and scalable 3-tier web application architecture on AWS using Terraform modules for infrastructure provisioning and Ansible for configuration management.

The architecture follows real-world best practices by isolating the Web, Application, and Database layers using public and private subnets.

## 🧰 Tools & Technologies Used
AWS (EC2, VPC, RDS, NAT Gateway,Security
Groups)

Terraform (Infrastructure as Code with Modules)

Ansible (Configuration Management)

Ubuntu Linux

Apache, PHP

MySQL (Amazon RDS)


## ✅ Prerequisites
Before starting, ensure you have:

1.AWS Account

2.IAM User with permissions for:
 
  * EC2

  * VPC
  * RDS
  * IAM

3.Local Machine Setup
  * Terraform installed
  * AWS CLI installed and configured
  * VS Code (or any editor)

4.Key Pair

 * Existing EC2 key pair (e.g.          mumbai-key.pem)

5.Basic Knowledge
  * AWS networking concepts
  * Terraform basics
  * Linux commands

  Steps to Deploy the Project

Step 1: Clone the Repository

    git clone <your-github-repo-url>
    cd 3-tier-application

Step 2: Configure Terraform Variables

Update values in variables.tf (if required):

AWS region

Key pair name

CIDR ranges

Step 3: Initialize Terraform

     terraform init

Step 4: Deploy Infrastructure

     terraform plan

     terraform apply

This will create:

VPC with public & private subnets (Multi-AZ)

Internet Gateway

NAT Gateway

Route tables

EC2 instances (Ansible, Web, App)

RDS MySQL instance

Security Groups

Step 5: Login to Ansible Control Node

     ssh -i mumbai-key.pem ubuntu@<ANSIBLE_PUBLIC_IP>

Step 6: Configure Ansible Inventory

Create inventory file on Ansible node:

[web]
<WEB_PUBLIC_IP>

[app]
<APP_PRIVATE_IP>

Step 7: Run Ansible Playbook

    ansible-playbook -i inventory setup.yml

This configures:

Web Tier: Apache/Nginx + HTML form

App Tier: Apache + PHP + DB connectivity

Step 8: Database Setup (One-Time)

Connect to RDS from App server:

     mysql -h <RDS_ENDPOINT> -u admin -p

CREATE DATABASE registration;

USE registration;

CREATE TABLE users ( id INT AUTO_INCREMENT PRIMARY KEY, name VARCHAR(100), email VARCHAR(100) );

Step 9: Access the Application

From browser:

     http://<WEB_PUBLIC_IP>

Submit the registration form → Data is stored in RDS

## 🔄 How the System Works

User accesses the Web Tier

Hosted on EC2 in public subnet

Displays HTML registration form

Web Tier sends request to App Tier

Uses private IP of App EC2

Traffic stays inside the VPC

App Tier processes the request

Apache + PHP handles form submission

Connects securely to RDS

Database Tier stores data

RDS MySQL in private subnet

Only accessible from App tier SG

NAT Gateway

Allows App tier to install packages

No inbound internet access

## 🔐 Security Best Practices Implemented

Private subnets for App & DB tiers

No direct internet access to App/DB

Security Group based access control

NAT Gateway for controlled outbound traffic

Infrastructure fully managed via IaC

🧹 Cleanup (Avoid AWS Charges)

     terraform destroy

## 🔹Summary
This project demonstrates the deployment of a secure 3-tier web application architecture on AWS using Terraform modules and Ansible automation. The infrastructure includes a public web tier, private application tier, and private database tier, all deployed inside a custom VPC. Terraform was used to provision AWS resources such as VPC, subnets, EC2 instances, NAT Gateway, and Amazon RDS, while Ansible was used to configure Apache, PHP, and application components. The application securely processes user registration data from the web tier and stores it in an RDS MySQL database, following real-world cloud security and networking best practices.




