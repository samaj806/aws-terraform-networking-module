output "vpc_id" {
  value = aws_vpc.this.id
}

output "public_subnets" {
  description = "This will be created if a subnet public value is set to TRUE"
  value       = local.output_public_subnets
}

output "private_subnets" {
  description = "This will be created if a subnet public value is set to FALSE"
  value       = local.output_private_subnets
}
