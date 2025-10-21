Update the terraform.tfvars file with your specific values:

Replace vpc_id with your existing VPC ID
Replace subnet_ids with at least 2 subnet IDs from different availability zones
Customize other variables as needed
Initialize Terraform:

terraform init
Plan the deployment:

terraform plan
Apply the configuration:

terraform apply



Key Features Included
Security Group: Automatically created with HTTP/HTTPS inbound rules
Target Group: Configured with health checks
HTTP Listener: Can forward traffic or redirect to HTTPS
HTTPS Listener: Optional, requires SSL certificate ARN
Access Logs: Optional S3 logging capability
Flexible Configuration: Supports both internet-facing and internal ALBs
Validation: Input validation for critical parameters
Important Notes
The ALB requires at least 2 subnets in different availability zones
For HTTPS listener, you'll need to provide a valid SSL certificate ARN from AWS Certificate Manager
The security group allows traffic from the specified CIDR blocks (default: 0.0.0.0/0)
Access logs require an S3 bucket with proper permissions
You can register targets (EC2 instances, IP addresses, etc.) to the target group after creation
This configuration provides a complete, production-ready ALB setup that you can customize based on your specific requirements.

