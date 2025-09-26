# terraform-aws-infra

Reusable Terraform stack for a 2-tier app on AWS:
- **VPC** (public + private subnets, optional NAT)
- **ALB** (HTTP + optional HTTPS)
- **EC2** via **Auto Scaling Group** + **Launch Template**
- **S3** bucket (versioned, encrypted, public access blocked)

## Layout

```
terraform-aws-infra/
├─ versions.tf
├─ providers.tf
├─ main.tf
├─ variables.tf
├─ outputs.tf
├─ envs/
│  ├─ dev.tfvars
│  ├─ test.tfvars
│  └─ prod.tfvars
└─ modules/
   ├─ vpc/
   ├─ s3/
   ├─ alb/
   └─ ec2_asg/
```

## Usage

Initialize and deploy any environment:

```bash
terraform init

# DEV
terraform plan  -var-file="envs/dev.tfvars"
terraform apply -var-file="envs/dev.tfvars"

# TEST
terraform plan  -var-file="envs/test.tfvars"
terraform apply -var-file="envs/test.tfvars"

# PROD
terraform plan  -var-file="envs/prod.tfvars"
terraform apply -var-file="envs/prod.tfvars"
```

### Notes
- Update `ami_id` in each tfvars to a hardened AMI in your region (Amazon Linux 2023 shown as example).
- Set `alb_enable_https=true` and provide an ACM certificate ARN (same region) for TLS.
- Avoid naming security groups with prefix `sg-` (AWS reserved).

## Clean-up

```bash
terraform destroy -var-file="envs/dev.tfvars"
```
