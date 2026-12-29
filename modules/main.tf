data "aws_ami" "amazon-linux-2023"{
    owners = ["amazon"]
    most_recent = true

    filter {
        name ="root-device-type"
        values = [ "ebs" ]
    }
    filter{
        name = "virtualization-type"
        values = [ "hvm" ]
    }
    filter {
      name = "owner-alias"
      values = [ "amazon" ]
    }
    filter{
        name = "architecture"
        values = [ "x86_64" ]
    }
    filter {
      name = "name"
      values = [ "al2023-ami-2023*" ]
    }
}

resource "aws_security_group" "tf-sec-gr" {
    name= "${var.sec-tag}-terraform-sec-gr"
    tags = {
      Name = var.sec-tag
    }
    dynamic "ingress" {
        for_each = var.docer-intance-ports
        iterator = port
        content {
          from_port = port.value
          to_port = port.value
          protocol = tcp
          cidr_blocks = [ "0.0.0.0/0" ]
        }
    }
    egress = {
        from_port = 0
        to_port = 0
        protocol = "-1"
        cidr_blocks = ["0.0.0.0/0"]
    }

}

resource "aws_instance" "tfmyec2" {
    instance_type = var.instancetype
    ami = data.aws_ami.amazon-linux-2023.id
    key_name = var.key-name
    vpc_security_group_ids = [aws_security_group.tf-sec-gr.id] # Write 
    tags = {
      Name = var.sec-tag
    }
    user_data = templatefile("${abspath(path.module)}/userdata.sh", {myserver = var.server-name})
    count = var.num-of-instance
}