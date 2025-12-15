# Terraform EC2 Instance Creation Project

## Project Overview

This project demonstrates how to create, verify, and destroy an Amazon EC2 instance using Terraform. It follows Infrastructure as Code (IaC) principles, where cloud resources are managed through configuration files instead of manual actions in the AWS Console.

The goal of this project is to show the complete lifecycle of an EC2 instance:

* Initializing Terraform
* Planning infrastructure changes
* Creating an EC2 instance
* Verifying the resource
* Destroying the instance safely

This project is commonly used for DevOps learning, interviews, and hands-on Terraform practice.

---

## Project Directory Structure

The project follows a simple and standard Terraform file structure:

terraform-ec2-project/

* main.tf        → Defines the EC2 resource and AWS provider
* variables.tf   → Contains configurable variables such as region and instance type
* outputs.tf     → Displays important information after resource creation
* README.md      → Project documentation and step-by-step explanation

---

## Prerequisites

Before starting this project, ensure the following requirements are met:

* An active AWS account
* An IAM user with permission to manage EC2 resources
* AWS CLI installed and configured on Ubuntu
* Terraform installed on Ubuntu
* Internet access to download Terraform provider plugins

---

## Step 1: AWS Credentials Configuration

Terraform uses AWS credentials to communicate with AWS services. The AWS CLI is configured with an access key, secret key, and default region.

Once configured, Terraform automatically uses these credentials to authenticate with AWS.

Purpose of this step:

* Allows Terraform to call AWS APIs
* Ensures resources are created in the correct AWS account

---

## Step 2: Writing Terraform Configuration Files

Terraform configuration files define the desired infrastructure state.

In this project:

* The provider configuration tells Terraform which cloud platform to use (AWS)
* The EC2 resource definition specifies the AMI, instance type, and instance name
* Variables allow flexibility without modifying core configuration files

Purpose of this step:

* Converts infrastructure requirements into code
* Makes infrastructure repeatable and version-controlled

---

## Step 3: Terraform Initialization

Terraform initialization prepares the working directory for use.

During this step, Terraform:

* Downloads the AWS provider plugin
* Sets up internal directories
* Prepares the backend for state management

Purpose of this step:

* Ensures Terraform can communicate with AWS
* Must be executed before any plan or apply action

---

## Step 4: Terraform Plan

Terraform plan is a dry-run operation.

It compares:

* The desired infrastructure (defined in configuration files)
* The current infrastructure (tracked in Terraform state)

Terraform then shows what actions will be performed, such as creating a new EC2 instance.

Purpose of this step:

* Prevents accidental changes
* Allows review before resource creation
* Often used for screenshots or approvals

---

## Step 5: Terraform Apply (Create EC2 Instance)

Terraform apply executes the plan and creates the EC2 instance in AWS.

During this step:

* Terraform sends a request to AWS EC2 APIs
* AWS launches the instance
* Terraform records resource details in the state file
* Output values such as instance ID and public IP are displayed

Purpose of this step:

* Provisions real cloud infrastructure
* Confirms successful resource creation

---

## Step 6: Verification of EC2 Instance

After successful creation, the EC2 instance can be verified by:

* Checking the AWS EC2 Console
* Confirming instance status is running
* Validating instance name, type, and region

Purpose of this step:

* Ensures Terraform-created resources exist and function correctly

---

## Step 7: Terraform Destroy (Delete EC2 Instance)

Terraform destroy removes all resources created by Terraform.

During this step:

* Terraform reads the state file
* Identifies managed resources
* Sends delete requests to AWS

Purpose of this step:

* Prevents unnecessary cloud costs
* Demonstrates full infrastructure lifecycle management

---

## State File Explanation

Terraform maintains a state file that tracks:

* Resource IDs
* Public IP addresses
* Availability Zones

This file allows Terraform to manage updates and deletions accurately.

Important note:
The state file should be protected and not publicly shared.

---

## Key Learning Outcomes

By completing this project, you learn:

* How Terraform interacts with AWS
* How Infrastructure as Code works
* How to safely create and destroy cloud resources
* How Terraform state management functions

---

## Use Cases

This project is useful for:

* DevOps beginners
* Terraform interview preparation
* AWS infrastructure automation practice
* Demonstrating Infrastructure as Code concepts

---
## outputs
<img width="1363" height="623" alt="Screenshot 2025-12-15 140310" src="https://github.com/user-attachments/assets/358aaf8a-ef64-4ceb-a27f-8e9ec5728088" />


## Conclusion

This Terraform EC2 project demonstrates a complete and safe workflow for managing AWS infrastructure using code. It highlights best practices such as planning changes, using variables, verifying resources, and destroying infrastructure when no longer needed.

Terraform ensures infrastructure consistency, repeatability, and automation, making it an essential tool for modern cloud and DevOps engineers.
