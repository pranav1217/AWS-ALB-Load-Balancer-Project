# ☁️ AWS Application Load Balancer Project

![AWS](https://img.shields.io/badge/AWS-EC2-orange?style=for-the-badge&logo=amazonaws)
![ALB](https://img.shields.io/badge/Application-Load%20Balancer-blue?style=for-the-badge)
![Apache](https://img.shields.io/badge/Apache-Web%20Server-red?style=for-the-badge&logo=apache)
![Amazon Linux](https://img.shields.io/badge/Amazon%20Linux-2023-green?style=for-the-badge)

## 📌 Project Overview

This project demonstrates how to deploy a highly available web application using an **AWS Application Load Balancer (ALB)**.

The ALB distributes incoming HTTP requests across **two Amazon EC2 instances** running **Amazon Linux 2023** with the Apache Web Server.

Refreshing the ALB DNS endpoint routes requests between both servers, proving that load balancing is working successfully.

---

# 🏗️ Architecture

```
                    Internet
                        │
                        ▼
        Application Load Balancer (ALB)
                        │
          ┌─────────────┴─────────────┐
          │                           │
          ▼                           ▼
      EC2 Instance 1             EC2 Instance 2
   (CloudCafe-Server1)       (CloudCafe-Server2)
          │                           │
      Apache Server             Apache Server
          │                           │
     Cloud Café Page          Cloud Café Page
```

---

# ☁️ AWS Services Used

- Amazon EC2
- Amazon VPC
- Application Load Balancer (ALB)
- Target Group
- Security Groups
- Amazon Linux 2023
- Apache HTTP Server

---

# 🚀 Features

- Internet-facing Application Load Balancer
- Two EC2 instances
- Apache Web Server
- Health Checks
- Automatic Traffic Distribution
- High Availability
- Fault Tolerance
- Multi-AZ Deployment

---

# 📂 Project Structure

```
AWS-ALB-Load-Balancer-Project
│
├── screenshots
│   ├── alb-server1.png
│   ├── alb-server2.png
│   ├── instance1.png
│   ├── instance2.png
│   ├── target-group.png
│
├── server1
│   ├── index.html
│   └── style.css
│
├── server2
│   ├── index.html
│   └── style.css
│
├── setup
│   ├── install-apache.sh
│   ├── security-group.md
│   ├── target-group.md
│   └── load-balancer.md
│
└── README.md
```

---

# ⚙️ Deployment Steps

### 1. Launch Two EC2 Instances

- Amazon Linux 2023
- t3.micro
- HTTP (80) enabled
- SSH (22) enabled

---

### 2. Install Apache

```bash
sudo dnf update -y
sudo dnf install httpd -y
sudo systemctl enable httpd
sudo systemctl start httpd
```

---

### 3. Deploy Website Files

- Server 1 displays:

```
Welcome to Cloud Café
Served by Server 1
```

- Server 2 displays:

```
Welcome to Cloud Café
Served by Server 2
```

---

### 4. Create Target Group

- Protocol: HTTP
- Port: 80
- Health Check Path: /

---

### 5. Create Application Load Balancer

- Internet Facing
- Listener: HTTP (80)
- Register Target Group

---

### 6. Test Load Balancer

Open the ALB DNS.

Refresh the page several times.

The response alternates between:

- Server 1
- Server 2

---

# 📸 Screenshots

## CloudCafe - Server 1

![Server1](screenshots/alb-server1.png)

---

## CloudCafe - Server 2

![Server2](screenshots/alb-server2.png)

---

## EC2 Instance 1

![Instance1](screenshots/instance1.png)

---

## EC2 Instance 2

![Instance2](screenshots/instance2.png)

---

## Target Group

![TargetGroup](screenshots/target-group.png)

---

# 🎯 Learning Outcomes

- Launch Amazon EC2 instances
- Configure Apache Web Server
- Create an Application Load Balancer
- Configure Target Groups
- Configure Health Checks
- Route traffic between multiple EC2 instances
- Understand High Availability Architecture

---

# 📈 Future Enhancements

- Auto Scaling Group
- HTTPS using ACM Certificate
- Route 53 Custom Domain
- CloudWatch Monitoring
- AWS WAF
- CI/CD using GitHub Actions

---

# 👨‍💻 Author

**Pranav Sutar**

GitHub: https://github.com/pranav1217

---

# ⭐ If you found this project useful, please consider giving it a Star.