# AWS EC2 Instance

Provisions a single EC2 instance running Amazon Linux 2023 with:

- An auto-discovered latest AL2023 AMI (works in any region)
- A security group (SSH in, all out)
- IMDSv2 enforced and an encrypted `gp3` root volume

## Usage

```bash
terraform init
terraform apply -var 'ssh_cidr=YOUR.IP.ADDR.0/32'
```

| Variable | Default | Description |
| --- | --- | --- |
| `region` | `us-east-1` | AWS region |
| `instance_type` | `t3.micro` | EC2 instance type |
| `ssh_cidr` | `0.0.0.0/0` | CIDR allowed to SSH — **lock this to your IP** |
| `root_volume_size` | `8` | Root volume size (GiB) |

Run `terraform destroy` when finished.

📖 Full walkthrough: [Deploy an EC2 instance with Terraform using the AWS provider](https://www.terraformpilot.com/articles/deploy-aws-ec2-instance-with-terraform-using-the-aws-provider/)
