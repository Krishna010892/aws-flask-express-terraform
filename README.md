Part 1: Single EC2 Deployment

Flask and Express are deployed on one EC2 instance

Ports:

Flask → 5000

Express → 3000

Provisioned using Terraform and user-data scripts



Part 2: Multiple EC2 Deployments

Flask backend on separate EC2

Express frontend on a separate EC2

Security groups configured for communication

Terraform is used for full provisioning



Part 3: Docker + ECS Deployment

Flask and Express containerized

Docker images pushed to ECR

ECS cluster created using Fargate

ALB configured for routing

Express service is successfully accessible via ALB DNS

And SS also mentioned in every folder
