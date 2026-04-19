# aws-terraform-networking-module

This module manages the creation of VPCs and SUBNETs, allowing for the creation of both Private and Public Subnets.

Example Usage:
```
module "vpc_local" {
  source = "../07-local-modules-vpc/modules/networking"

  vpc_config = {
    cidr_block = "10.0.0.0/16"
    Name       = "terraform-local-module_vpc"
  }

  subnet_config = {
    subnet_1 = {
      cidr_block = "10.0.0.0/24"
      public     = false
      az         = "us-east-1a"
    }

    subnet_2 = {
      cidr_block = "10.0.10.0/24"
 # public subnets are indicated by setting the "Public" option to true.
      public     = true
      az         = "us-east-1b"
    }
  }
}

```