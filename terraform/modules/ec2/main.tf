data "aws_ami" "ubuntu" {

}

data "http" "my_public_ip" {
  url = "https://checkip.amazonaws.com/"
}

resource "aws_key_pair" "deployer" {
    key_name   = "${var.project_name}-${var.environment}-key"
    public_key = file("${path.module}/${var.key_name}.pub")
}

module "security_group" {
  source = "terraform-aws-modules/security-group/aws"
  version = "5.3.1"

  name        = "${var.project_name}-${var.environment}-sg"
  description = "Security group for Jenkins server"
  vpc_id      = var.vpc_id

  ingress_cidr_blocks      = ["10.10.0.0/16"]
  ingress_rules            = ["https-443-tcp"]

  ingress_with_cidr_blocks = [
    {
      from_port   = 8080
      to_port     = 8080
      protocol    = "tcp"
      description = "Jenkins Port"
      cidr_blocks = "${data.http.my_public_ip.body}/32"
    },
  ]
}

module "ec2_instance" {
  source  = "terraform-aws-modules/ec2-instance/aws"
  version = "6.1.5"

  name = "${var.project_name}-${var.environment}-ec2"
  instance_type = var.instance_type
  key_name      = var.key_name
  monitoring    = true
  subnet_id     = "subnet-eddcdzz4"


}