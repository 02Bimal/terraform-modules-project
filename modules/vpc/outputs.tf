output "vpc_id" {
  value = aws_vpc.vpc_rn.id
}

output "public_subnet_id" {
  value = aws_subnet.public.id
}
