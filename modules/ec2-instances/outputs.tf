output "instance_id" {
  value = aws_instance.ec2_rn.id
}

output "public_ip" {
  value = aws_instance.ec2_rn.public_ip
}
