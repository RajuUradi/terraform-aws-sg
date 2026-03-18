resource "aws_security_group" "main" {
    name= "${var.project}-${var.environment}-${var.sgname}"
    description="ALLOW TLS inbound tracffic for ${var.project} for ${var.sgname}"
    vpc_id=var.vpcid

    egress{
        from_port = 0
        to_port =0
        protocol = "-1"
        cidr_blocks=["0.0.0.0/0"]
    }

    tags=merge(local.tags,var.tags ,{Name="${var.project}-${var.environment}-${var.sgname}"})
}