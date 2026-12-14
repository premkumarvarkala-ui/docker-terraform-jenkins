
output "existing_ec2_instance_id" {
  value = data.aws_instance.existing.id
}

output "existing_ec2_private_ip" {
  value = data.aws_instance.existing.private_ip
}

output "existing_ec2_vpc_id" {
  value = data.aws_vpc.existing.id
}

output "existing_ec2_subnet_id" {
  value = data.aws_subnet.existing.id
}

output "existing_security_group_ids" {
  value = [
    for sg in data.aws_security_group.existing :
    sg.id
  ]
}

output "docker_installation_status" {
  value = "Docker installation provisioner completed"
}
