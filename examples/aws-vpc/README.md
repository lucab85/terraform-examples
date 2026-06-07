# AWS VPC (public + private subnets)

A production-shaped VPC across two Availability Zones:

- VPC with DNS support/hostnames
- 2 public subnets (auto-assign public IP) + 2 private subnets
- Internet Gateway for public egress
- A single NAT Gateway so private subnets can reach the internet outbound
- Separate public/private route tables, wired to the right subnets

Subnet CIDRs are derived from the VPC CIDR with `cidrsubnet()`, so changing
`vpc_cidr` reshapes everything automatically.

## Usage

```bash
terraform init
terraform apply
```

| Variable | Default | Description |
| --- | --- | --- |
| `region` | `us-east-1` | AWS region |
| `name` | `tf-example` | Name prefix for resources |
| `vpc_cidr` | `10.0.0.0/16` | VPC CIDR block |

> **Cost note:** a NAT Gateway costs ~$32/month plus data processing. Run
> `terraform destroy` when you're done experimenting. For production HA, deploy
> one NAT Gateway per AZ.

📖 Full walkthrough: [Terraform AWS VPC complete example](https://www.terraformpilot.com/articles/terraform-aws-vpc-complete-example/)
