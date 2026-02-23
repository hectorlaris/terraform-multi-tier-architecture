# Terraform Multi-Tier Architecture

This Terraform configuration converts the CloudFormation template from `Task1 -CloudFormation.yaml` to Terraform infrastructure-as-code format.

## Overview

This configuration creates a complete AWS networking foundation with:

- **1 VPC** with DNS support and hostnames enabled
- **1 Internet Gateway** for public internet access
- **6 Subnets** organized across 2 Availability Zones:
  - 2 Public Subnets (for NAT Gateways and load balancers)
  - 2 Application Subnets (for application servers)
  - 2 Database Subnets (for RDS and databases)
- **2 NAT Gateways** with Elastic IPs (one per AZ for high availability)
- **3 Route Tables** (1 public, 2 private for each AZ)
- **Proper routing** through Internet Gateway and NAT Gateways
- **3 Security Groups**:
  - AppInstanceSecurityGroup: Allows HTTP traffic
  - RDSSecurityGroup: For RDS instances
  - EFSMountTargetSecurityGroup: For EFS mount targets

## File Structure

- **terraform.tf** - Provider configuration and Terraform version requirements
- **variables.tf** - Input variables for customization
- **vpc.tf** - VPC, Internet Gateway, and Route Tables
- **subnets.tf** - All subnets and Route Table associations
- **nat.tf** - NAT Gateways and Elastic IP addresses
- **security_groups.tf** - Security groups configuration
- **outputs.tf** - Output values for reference and cross-stack integration
- **terraform.tfvars.example** - Example variables file (copy and rename to terraform.tfvars)

## Usage

### 1. Initialize Terraform

```bash
terraform init
```

### 2. Create a terraform.tfvars file (optional)

Copy the example file and customize if needed:

```bash
cp terraform.tfvars.example terraform.tfvars
```

### 3. Review the plan

```bash
terraform plan
```

### 4. Apply the configuration

```bash
terraform apply
```

### 5. Destroy resources (when done)

```bash
terraform destroy
```

## Variables

All variables have sensible defaults matching the original CloudFormation template:

- `aws_region` - AWS region (default: us-east-1)
- `vpc_cidr` - VPC CIDR block (default: 10.0.0.0/16)
- `public_subnet_1_cidr` - Public Subnet 1 CIDR (default: 10.0.0.0/24)
- `public_subnet_2_cidr` - Public Subnet 2 CIDR (default: 10.0.1.0/24)
- `app_subnet_1_cidr` - App Subnet 1 CIDR (default: 10.0.2.0/24)
- `app_subnet_2_cidr` - App Subnet 2 CIDR (default: 10.0.3.0/24)
- `database_subnet_1_cidr` - Database Subnet 1 CIDR (default: 10.0.4.0/24)
- `database_subnet_2_cidr` - Database Subnet 2 CIDR (default: 10.0.5.0/24)
- `common_tags` - Tags applied to all resources

## Outputs

Key outputs available after deployment:

- `vpc_id` - VPC ID
- `database_subnet_1_id` / `database_subnet_2_id` - Database subnet IDs
- `app_instance_security_group_id` - Application security group ID
- `rds_security_group_id` - RDS security group ID
- `efs_mount_target_security_group_id` - EFS security group ID

These outputs can be referenced in other Terraform modules or configurations.

## Key Differences from CloudFormation

1. **Data Source for AZs**: Uses `data.aws_availability_zones` to dynamically fetch available zones instead of hardcoded selection
2. **No Explicit Outputs Export**: CloudFormation uses `Export` for cross-stack references; Terraform outputs serve the same purpose
3. **Security Group Rules**: Explicitly defined egress rules (CloudFormation implicitly allows all egress by default)
4. **Default Tags**: Uses provider-level default tags instead of tagging each resource individually
5. **Lifecycle Dependencies**: Explicit `depends_on` for NAT Gateway and EIP relationships

## Best Practices Applied

- Resources organized into logical files by function
- Descriptive resource names matching CloudFormation logical IDs
- All resources tagged for better resource management
- Input variables for easy customization
- Comprehensive outputs for integration
- Clear documentation and comments
