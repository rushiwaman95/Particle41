Terraform ECS Fargate Infrastructure
This project sets up a production-ready AWS environment to run a Docker container on Port 8080. It uses ECS Fargate (Serverless), a Load Balancer, and a secure VPC.
# 1. Prerequisites
Before running the code, you must have:
Terraform installed.
AWS CLI installed and configured (aws configure).
One-Time Backend Setup
Since we use S3 to store the Terraform state, you must run these commands once to create the bucket and lock table:
code
Bash
### 1. Create S3 Bucket (Change the name 'my-unique-company-tf-state' to something unique)
```bash
aws s3api create-bucket --bucket my-unique-company-tf-state --region us-east-1
```

### 2. Enable Versioning
```bash
aws s3api put-bucket-versioning --bucket my-unique-company-tf-state --versioning-configuration Status=Enabled
```

### 3. Create Lock Table
```bash
aws dynamodb create-table --table-name terraform-lock --attribute-definitions AttributeName=LockID,AttributeType=S --key-schema AttributeName=LockID,KeyType=HASH --provisioned-throughput ReadCapacityUnits=1,WriteCapacityUnits=1 --region us-east-1
```

Important: Open backend.tf and update the bucket field with the name you chose above.

# 2. Configuration
Open ```variables.tf``` to configure your deployment. 
The most important variables are:
Variable	Description	Default
container_image	The URL of your docker image (e.g., nginx:latest or ECR URL).	gcr.io/.../hello-app:2.0
container_port	The port your container listens on.	8080
app_name	The name used for all resources.	my-docker-app
aws_region	AWS Region to deploy to.	us-east-1

# 3. How to Deploy

#### Step 1: Initialize
Downloads plugins and connects to the S3 backend.
```bash 
terraform init 
```

#### Step 2: Preview
Checks what will be created.
```bash
terraform plan
```
#### Step 3: Apply
Creates the infrastructure.
```bash
terraform apply
```
Type yes when asked to confirm.

#### 4. Accessing the App
Once terraform apply finishes, it will show an output like this:

Outputs:
```alb_dns_name = "my-docker-app-alb-123456789.us-east-1.elb.amazonaws.com"```
Copy that URL into your browser. It routes traffic from Port 80 (Load Balancer) -> Port 8080 (Your Container).

#### 5. Cleanup
To delete all resources and stop paying for them:

```bash
terraform destroy
```