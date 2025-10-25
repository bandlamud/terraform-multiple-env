resource "aws_instance" "example" {
  ami           = var.ami_id
  instance_type = var.instance_type
  vpc_security_group_ids = [aws_security_group.allow-all.id]

  tags = merge(
    local.comman_tags,
    {
      Name = "${local.comman_name}-tfvars-multi-env"
    }
  )
}

resource "aws_security_group" "allow-all" {
  name   = "${local.comman_name}-tfvars-multi-env"

   egress {
    from_port        = var.egress_from_port
    to_port          = var.egress_to_port
    protocol         = var.egress_protocall
    cidr_blocks      = var.cidr
  }

    ingress {
    from_port        = var.ingress_from_port
    to_port          = var.ingress_to_port
    protocol         = var.ingress_protocall
    cidr_blocks      =  var.cidr
  }
}

