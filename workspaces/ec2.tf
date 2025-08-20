resource "aws_instance" "roboshop" {
    ami = var.ami_id
    count = length(var.instances)
    instance_type = lookup(var.instance_type,terraform.workspace,"t3.large")
    vpc_security_group_ids = [aws_security_group.allow-all.id]
  tags = merge(
    var.common_tags,{
      Name = "${var.instances[count.index]}-${terraform.workspace}"
      Component = var.instances[count.index]
      Environment = terraform.workspace
    }
  )
}
resource "aws_security_group" "allow-all" {
    name = "${var.sg_name}-${terraform.workspace}"
    description = "allowing all traffic"
    ingress {
        from_port = var.from_port
        to_port = var.to_port
        protocol = var.protocol
        cidr_blocks = var.cidr_blocks
        ipv6_cidr_blocks = ["::/0"]
    }
    egress {
        from_port = var.from_port
        to_port = var.to_port
        protocol = var.protocol
        cidr_blocks = var.cidr_blocks
        ipv6_cidr_blocks = ["::/0"]  
    }
  tags = merge(
    var.common_tags,
    {
      Name = "${var.sg_name}-${terraform.workspace}"
    }
  )
}