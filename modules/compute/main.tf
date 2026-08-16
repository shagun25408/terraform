# ---------------------------------------------------------
# Web Tier
# ---------------------------------------------------------

resource "aws_instance" "web" {
  count = var.web_count

  ami           = "ami-0f58b397bc5c1f2e8"
  instance_type = "t3.micro"

  subnet_id              = var.public_subnet_id
  vpc_security_group_ids = [var.web_security_group_id]

  key_name = var.key_name

  tags = {
    Name = "lab2-web-${count.index + 1}"
  }
}
# ---------------------------------------------------------
# Database Tier
# ---------------------------------------------------------

resource "aws_instance" "db" {
  ami           = "ami-0f58b397bc5c1f2e8"
  instance_type = "t3.micro"

  subnet_id              = var.private_subnet_id
  vpc_security_group_ids = [var.db_security_group_id]

  key_name = var.key_name

  tags = {
    Name = "lab2-database"
  }
}