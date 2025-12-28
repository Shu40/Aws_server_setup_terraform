# 🚀 AWS VPC + EC2 + Nginx Infrastructure using Terraform

This project demonstrates **Infrastructure as Code (IaC)** using **Terraform** to provision a complete AWS networking setup along with an **EC2 instance running Nginx**.

The setup includes a **custom VPC**, **public & private subnets**, **Internet Gateway**, **route tables**, **security groups**, and an **EC2 web server** accessible over HTTP.

---

## 📌 Project Highlights

✅ Fully automated AWS infrastructure using Terraform  
✅ Custom VPC with CIDR `10.0.0.0/16`  
✅ Public & Private Subnets  
✅ Internet Gateway + Route Table configuration  
✅ EC2 instance with **Nginx installed via user_data**  
✅ HTTP access enabled using Security Groups  
✅ Clean and modular Terraform file structure  

---

## 🧱 Architecture Overview

- **VPC**: Custom VPC for isolated networking  
- **Public Subnet**: Hosts EC2 instance with public IP  
- **Private Subnet**: Reserved for future private resources  
- **Internet Gateway**: Enables internet access  
- **Route Table**: Routes public traffic via IGW  
- **Security Group**: Allows HTTP (80) & SSH (22)  
- **EC2 Instance**: Nginx web server  

---

## 📁 Project Structure

```bash
aws-vpc-nginx-ec2/
│
├── .terraform/               # Terraform internal files
├── .terraform.lock.hcl       # Provider lock file
├── .gitignore
│
├── providers.tf              # AWS provider configuration
├── main.tf                   # VPC, subnets, IGW, route table
├── security_group.tf         # Security group rules
├── ec2.tf                    # EC2 instance + Nginx setup
├── outputs.tf                # Output values (Public IP etc.)
│
└── README.md                 # Project documentation
⚙️ Prerequisites

Before running this project, ensure you have:
AWS Account
AWS CLI configured (aws configure)
Terraform installed (v1.3+ recommended)
IAM user with EC2 & VPC permissions
#step for run terraform
2️⃣ Initialize Terraform
terraform init
3️⃣ Validate Configuration
terraform validate
4️⃣ Review Execution Plan
terraform plan
5️⃣ Apply Infrastructure
terraform apply
Type yes when prompted.


#.........................................................................#
🔒 Security Notes
HTTP (80) and SSH (22) are open to 0.0.0.0/0 for demo purposes
For production, restrict SSH to your IP only
#................................................................................................
📈 Future Enhancements
Add NAT Gateway for private subnet
Auto Scaling Group + Load Balancer
HTTPS using ACM + ALB
Modular Terraform structure
CI/CD with GitHub Actions

👨‍💻 Author
Shubham kumar
Cloud & DevOps Enthusiast
Terraform | AWS | Linux | Networking