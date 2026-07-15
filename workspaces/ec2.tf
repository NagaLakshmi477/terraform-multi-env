resource "aws_instance" "Roboshop" {
    count = length(var.instances)
    ami = var.ami_id
    instance_type =lookup(var.instance_type,terraform.workspace)
    vpc_security_group_ids = [aws_security_group.allow_alls.id]

    tags = merge(
        var.common_tags,
        {
            Name = "${var.project}-${var.instances[count.index]}-${terraform.workspace}"
            Component = var.instances[count.index]
            Environment = terraform.workspace
        }
    )
}


resource "aws_security_group" "allow_alls" {
    name = "${var.sg_name}-${terraform.workspace}"
    description = var.sg_discription

    ingress {
        from_port = var.from_port
        to_port = var.to_port
        protocol = "-1"
         cidr_blocks      = ["0.0.0.0/0"]
  ipv6_cidr_blocks = ["::/0"]
    }

    egress {
        from_port = var.from_port
        to_port = var.to_port
         cidr_blocks      = ["0.0.0.0/0"]
  ipv6_cidr_blocks = ["::/0"]
        protocol = "-1"
    }

    tags = merge(
        var.common_tags,
        {
            Name = "${var.sg_name}-${terraform.workspace}"
        }
    )

}