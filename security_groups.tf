#########
# App Instance Security Group
#########
resource "aws_security_group" "app_instances" {
  name_prefix = "app-instance-sg-"
  description = "Security Group allowing HTTP traffic for lab instances"
  vpc_id      = aws_vpc.lab.id

  ingress {
    description = "HTTP from anywhere"
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "AppInstanceSecurityGroup"
  }
}

#########
# RDS Security Group
#########
resource "aws_security_group" "rds" {
  name_prefix = "rds-sg-"
  description = "Security Group allowing RDS instances to have internet traffic"
  vpc_id      = aws_vpc.lab.id

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "RDSSecurityGroup"
  }
}

#########
# EFS Mount Target Security Group
#########
resource "aws_security_group" "efs_mount_target" {
  name_prefix = "efs-mount-target-sg-"
  description = "Security Group allowing traffic between EFS Mount Targets and Amazon EC2 instances"
  vpc_id      = aws_vpc.lab.id

  ingress {
    description              = "NFS from App instances"
    from_port                = 80
    to_port                  = 80
    protocol                 = "tcp"
    source_security_group_id = aws_security_group.app_instances.id
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "EFSMountTargetSecurityGroup"
  }
}
