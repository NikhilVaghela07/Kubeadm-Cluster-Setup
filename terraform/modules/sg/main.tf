resource "aws_security_group" "sg" {
  name = var.sg_name
  tags = var.tags

  ingress {
    description = "Allow communication between cluster nodes"
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    self        = true
  }

  dynamic "ingress" {
    for_each = toset(var.ports)
    content {
      from_port   = ingress.value
      to_port     = ingress.value
      protocol    = var.protocol_incommig
      cidr_blocks = var.cidr_ipv4
    }
  }
}

resource "aws_vpc_security_group_egress_rule" "outgoing" {
  security_group_id = aws_security_group.sg.id
  cidr_ipv4         = "0.0.0.0/0"
  ip_protocol       = var.ip_protocol_outgooing
}