# EC2 Instance with Terraform

## Prerequisites
- Terraform installed
- AWS CLI configured with credentials
- AWS account with appropriate permissions

## Usage

1. Clone or create the project directory
2. Update `terraform.tfvars` with your values
3. Initialize Terraform:
   ```bash
   terraform init
   ```
4. Review the execution plan:
   ```bash
   terraform plan
   ```
5. Apply the configuration:
   ```bash
   terraform apply
   ```
6. Access the web server using the output URL

## Cleanup
To destroy all resources:
```bash
terraform destroy
```