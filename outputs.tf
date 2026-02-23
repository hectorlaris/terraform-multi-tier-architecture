output "region" {
  description = "Lab Region"
  value       = data.aws_availability_zones.available.names[0]
}

output "database_subnet_1_cidr" {
  description = "CIDR block for the DB Subnet in AZ a"
  value       = var.database_subnet_1_cidr
}

output "database_subnet_2_cidr" {
  description = "CIDR block for the DB Subnet in AZ b"
  value       = var.database_subnet_2_cidr
}

output "database_subnet_1_id" {
  description = "The Subnet ID for the DB Subnet in AZ a"
  value       = aws_subnet.database_az1.id
}

output "database_subnet_2_id" {
  description = "The Subnet ID for the DB Subnet in AZ b"
  value       = aws_subnet.database_az2.id
}

output "app_instance_security_group_id" {
  description = "The Security Group ID for the Lab Instance Security Group"
  value       = aws_security_group.app_instances.id
}

output "efs_mount_target_security_group_id" {
  description = "The Security Group ID for the Lab EFS Mount Target"
  value       = aws_security_group.efs_mount_target.id
}

output "rds_security_group_id" {
  description = "The Security Group ID for the Lab RDS cluster"
  value       = aws_security_group.rds.id
}

output "vpc_id" {
  description = "The VPC ID for the lab"
  value       = aws_vpc.lab.id
}

output "public_subnet_1_id" {
  description = "The Subnet ID for Public Subnet 1"
  value       = aws_subnet.public_az1.id
}

output "public_subnet_2_id" {
  description = "The Subnet ID for Public Subnet 2"
  value       = aws_subnet.public_az2.id
}

output "app_subnet_1_id" {
  description = "The Subnet ID for App Subnet 1"
  value       = aws_subnet.app_az1.id
}

output "app_subnet_2_id" {
  description = "The Subnet ID for App Subnet 2"
  value       = aws_subnet.app_az2.id
}
