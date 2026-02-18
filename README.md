# AWS Scalable Apache Infrastructure using Terraform

## 📌 Overview

This project provisions a scalable and highly available web infrastructure on AWS using Terraform (Infrastructure as Code).

The architecture includes a custom VPC, networking components, Application Load Balancer (ALB), Launch Template, Auto Scaling Group (ASG), and Apache web server installation on EC2 instances.

The system is designed to demonstrate production-style cloud architecture with elasticity, high availability, and remote state management.

All infrastructure is deployed on Amazon Web Services.

---

## 🏗 Architecture Components

### Networking Layer

* Custom VPC
* Public Subnets (Multi-AZ)
* Internet Gateway
* Route Tables and Associations
* Security Groups

### Compute & Scaling Layer

* Launch Template

  * AMI
  * Instance Type
  * Root Volume (8GB configured via block device mapping)
  * User Data (Apache installation)
* Auto Scaling Group

  * Minimum, Desired, Maximum capacity
  * Multi-AZ deployment
  * Attached to Target Group

### Load Balancing Layer

* Application Load Balancer (ALB)
* Target Group
* Listener (HTTP : 80)
* Health Checks

### State Management

* Remote Backend using S3
* DynamoDB for state locking

---

## 🌐 Architecture Flow

Browser
→ Internet
→ Application Load Balancer
→ Listener (Port 80)
→ Target Group
→ Auto Scaling Group
→ EC2 Instances
→ Apache

The Load Balancer distributes traffic across healthy instances.
The Auto Scaling Group ensures automatic scaling and instance replacement.

---

## ⚠️ Important Configuration Step (Before Running Terraform)

This project uses a remote backend for storing Terraform state.

Before running `terraform init`, you **must update the S3 bucket name inside `providers.tf`.**



### Open:

```
providers.tf
```

### Locate the backend block:

```
backend "s3" {
  bucket         = "your-bucket-name"
  key            = "terraform.tfstate"
  region         = "your-region"
  dynamodb_table = "your-dynamodb-table"
  encrypt        = true
}
```

### Replace:

* `"your-bucket-name"` with your actual S3 bucket name
* `"your-region"` with your AWS region
* `"your-dynamodb-table"` with your DynamoDB table name

Before running `terraform init`, you **must update the path of the private key inside `auto_scale_group/key_pair.tf`.**

### Locate the keypair block:

```
resource "local_file" "private_key" {
    content = tls_private_key.key_pair.private_key_pem
    filename = "<Your_Path>"
    file_permission = "0400"
  
}
```

### Replace:

* `"<Your_Path>"` with your path to store private key


If these two step is skipped, Terraform initialization will fail.

Make sure the S3 bucket and DynamoDB table already exist before running `terraform init`.

---

## 🚀 Deployment Steps

### 1️⃣ Prerequisites

* Terraform installed
* AWS CLI configured
* Valid IAM credentials
* S3 bucket created for remote backend
* DynamoDB table created for state locking

Configure AWS credentials locally:

```
aws configure
```

Or via environment variables.

---

### 2️⃣ Initialize Terraform

```
terraform init
```

This will configure the remote backend and download provider plugins.

---

### 3️⃣ Review Execution Plan

```
terraform plan
```

---

### 4️⃣ Apply Infrastructure

```
terraform apply
```

After successful deployment, Terraform will output:

* ALB DNS Name
* VPC ID
* Auto Scaling Group name
* A private key which you can use to ssh into the ec2 instance
Access the application using:

```
http://<alb-dns-name>
```

You should see the Apache default page served from an instance managed by the Auto Scaling Group.

---

## 🔐 Security Considerations

* No credentials stored in code
* `.gitignore` excludes sensitive files
* SSH access should be restricted to specific IP ranges
* Remote state prevents local state conflicts
* Instances are automatically replaced if unhealthy

---

## 📊 Architectural Highlights

This project demonstrates:

* Infrastructure as Code (IaC)
* Load balancing
* Elastic auto scaling
* High availability (Multi-AZ)
* Remote backend configuration
* Production-style Terraform structure
