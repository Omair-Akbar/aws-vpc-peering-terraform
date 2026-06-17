# AWS VPC Peering with Terraform — Non-Transitive Peering Demo

A modular Terraform project that provisions three AWS VPCs connected through VPC peering, with one EC2 instance in each, to demonstrate a core AWS networking limitation: **VPC peering connections are not transitive.**

![Architecture diagram](./vpc_peering_diagram.png)

## What this project demonstrates

Three VPCs are peered in a hub-and-spoke pattern:

- **VPC-A** (`10.0.0.0/16`) peers with **VPC-B**
- **VPC-B** (`10.1.0.0/16`) peers with **both VPC-A and VPC-C**
- **VPC-C** (`10.2.0.0/16`) peers with **VPC-B**

There is no peering connection between VPC-A and VPC-C. Even though VPC-B can reach both of them directly, traffic from A cannot reach C through B — AWS does not route across two separate peering connections. This is proven here at the route table level, not just asserted: A's route table has a route to B's CIDR but no route to C's CIDR, and vice versa.

## Architecture

Each VPC contains:

- One public subnet with an internet gateway and a route table
- One EC2 instance (Amazon Linux 2023, `t3.micro`) for connectivity testing
- A security group allowing SSH (22) and ICMP from the operator's IP and from peered VPC CIDRs only

See the diagram above, or `vpc_peering_diagram.svg` for the vector version.

## Project structure

```
.
├── main.tf                  # Root module: wires vpc, peering, and ec2 modules together
├── variables.tf             # Root input variables (CIDRs, region, key pair, operator IP)
├── outputs.tf                # Public/private IPs of all three EC2 instances
├── providers.tf              # Terraform and AWS provider configuration
├── terraform.tfvars          # Environment-specific values (not committed with real secrets)
└── modules/
    ├── vpc/                   # VPC, public subnet, IGW, route table
    ├── peering/                # VPC peering connection + bidirectional routes
    └── ec2/                    # Security group + EC2 instance
```

## Modules

| Module | Responsibility |
|---|---|
| `vpc` | Creates one VPC with a public subnet, internet gateway, route table, and route table association. Called once per VPC with different CIDR inputs. |
| `peering` | Creates a single `aws_vpc_peering_connection` between two VPCs and adds one route in each direction. Called once per peering pair (A↔B, B↔C). |
| `ec2` | Creates a security group (SSH + ICMP, scoped to specific CIDRs) and one EC2 instance in a given subnet. Called once per VPC. |

## Prerequisites

- Terraform >= 1.5.0
- An AWS account with credentials configured (`aws configure` or environment variables)
- An existing EC2 key pair in your target region
- Your current public IP address (for the SSH security group rule)

## Usage

```bash
git clone <this-repo-url>
cd aws-vpc-peering-terraform

# Edit terraform.tfvars with your own values:
#   key_pair_name = "your-key-pair-name"
#   my_ip         = "your.public.ip/32"

terraform init
terraform plan
terraform apply
terraform output
```

`terraform output` prints the public and private IP of each instance.

## Testing the non-transitive behavior

```bash
# SSH into each instance using its public IP
ssh -i your-key.pem ec2-user@<public_ip>

# From the VPC-A instance, ping VPC-B's private IP → succeeds
ping <vpc_b_private_ip>

# From the VPC-B instance, ping both VPC-A's and VPC-C's private IPs → both succeed
ping <vpc_a_private_ip>
ping <vpc_c_private_ip>

# From the VPC-A instance, ping VPC-C's private IP → fails / times out
ping <vpc_c_private_ip>
```

The last command is the point of the project: A and B are connected, B and C are connected, but A and C are not — and no amount of waiting or retrying changes that, because the route simply doesn't exist.

## Cost note

`t3.micro` is free-tier eligible (750 combined instance-hours per month across an account). Running three instances simultaneously consumes hours three times as fast. Always run `terraform destroy` after testing:

```bash
terraform destroy
```

## What this project covers

- Modular Terraform design: reusable `vpc`, `peering`, and `ec2` modules called multiple times with different inputs
- VPC peering connections and bidirectional route table entries
- The distinction between security groups (who's allowed in) and route tables (whether traffic can arrive at all)
- Why VPC peering is non-transitive, demonstrated with real `ping`/`SSH` tests rather than just documentation

## Author

Muhammad Omair Akbar — software engineering student and self-taught full-stack developer, building hands-on DevOps and cloud infrastructure skills.