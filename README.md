# VPC Peering

Terraform to create a VPC peering connection between two VPCs in the same AWS account and region. It automatically:

- Creates and accepts the peering connection
- Enables DNS resolution across the peering link
- Discovers every route table in both VPCs and adds the necessary bidirectional routes

## Prerequisites

- Terraform >= 1.5.0
- AWS credentials configured (via environment variables, `~/.aws/credentials`, or an IAM role)
- Both VPCs must be in the same AWS account and region
- The two VPC CIDR blocks must not overlap

## Usage

1. Copy the example vars file and fill in your values:

   ```bash
   cp terraform.tfvars.example terraform.tfvars
   ```

2. Edit `terraform.tfvars`:

   ```hcl
   region = "us-east-2"
   name   = "clusterA-clusterB-peering"

   vpc_a_id   = "vpc-xxxxxxxxxxxxxxxxx"   # requester VPC
   vpc_a_cidr = "10.0.0.0/16"

   vpc_b_id   = "vpc-yyyyyyyyyyyyyyyyy"   # accepter VPC
   vpc_b_cidr = "10.100.0.0/16"

   tags = {
     Environment = "production"
   }
   ```

3. Initialize, plan, and apply:

   ```bash
   terraform init
   terraform plan
   terraform apply
   ```

## Inputs

| Name | Description | Type | Required |
|------|-------------|------|----------|
| `region` | AWS region where both VPCs live | `string` | yes |
| `name` | Name tag applied to all created resources | `string` | yes |
| `vpc_a_id` | Requester VPC ID | `string` | yes |
| `vpc_a_cidr` | Requester VPC CIDR block | `string` | yes |
| `vpc_b_id` | Accepter VPC ID | `string` | yes |
| `vpc_b_cidr` | Accepter VPC CIDR block | `string` | yes |
| `tags` | Additional tags to apply to all resources | `map(string)` | no |

## Outputs

| Name | Description |
|------|-------------|
| `vpc_peering_connection_id` | ID of the VPC peering connection |
| `vpc_a_route_table_ids` | Route table IDs updated in VPC A |
| `vpc_b_route_table_ids` | Route table IDs updated in VPC B |

## Project Structure

```
.
├── main.tf                  # Calls the vpc-peering module
├── providers.tf             # AWS provider configuration
├── variables.tf             # Input variable declarations
├── versions.tf              # Terraform and provider version constraints
├── terraform.tfvars         # Your values (not committed to source control)
├── terraform.tfvars.example # Template — copy this to terraform.tfvars
└── modules/
    └── vpc-peering/         # Reusable peering module
        ├── main.tf
        ├── variables.tf
        └── outputs.tf
```

## Teardown

```bash
terraform destroy
```

This removes the peering connection and all routes that were added. It does not affect the VPCs or any other existing route table entries.
