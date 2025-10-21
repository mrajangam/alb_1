# Required Variables
vpc_id     = "vpc-xxxxxxxxx"  # Replace with your existing VPC ID
subnet_ids = [
  "subnet-xxxxxxxxx",  # Replace with your first subnet ID
  "subnet-yyyyyyyyy"   # Replace with your second subnet ID (different AZ)
]
alb_name = "my-application-load-balancer"

# Optional Variables - Customize as needed
internal                = false  # Set to true for internal ALB
allowed_cidr_blocks    = ["0.0.0.0/0"]  # Restrict as needed for security
enable_deletion_protection = false
idle_timeout           = 60

# Target Group Configuration
target_group_port     = 80
target_group_protocol = "HTTP"

# Health Check Configuration
health_check_path                = "/"
health_check_healthy_threshold   = 2
health_check_unhealthy_threshold = 2
health_check_timeout            = 5
health_check_interval           = 30
health_check_matcher            = "200"

# Listener Configuration
enable_http_listener        = true
enable_https_listener       = false  # Set to true if you have SSL certificate
http_listener_action_type   = "forward"  # Use "redirect" to redirect HTTP to HTTPS

# HTTPS Configuration (uncomment and configure if enabling HTTPS)
# ssl_policy      = "ELBSecurityPolicy-TLS-1-2-2017-01"
# certificate_arn = "arn:aws:acm:region:account:certificate/certificate-id"

# Access Logs (optional)
enable_access_logs  = false
# access_logs_bucket = "my-alb-access-logs-bucket"
# access_logs_prefix = "alb-logs"

# Tags
tags = {
  Environment = "production"
  Project     = "my-project"
  Owner       = "devops-team"
}
