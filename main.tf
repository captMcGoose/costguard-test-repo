terraform {
  required_version = ">= 1.5.0"
}

provider "aws" {
  region = "us-east-1"
}
/**
 * Test comment for demonstration purposes.
 */
resource "aws_db_instance" "prod_db" {
  allocated_storage    = 20
  engine               = "postgres"
  engine_version       = "15"
  instance_class       = "db.m6i.large"
  username             = "postgres"
  password             = "postgres123!"
  db_name              = "appdb"
  skip_final_snapshot  = true
}

resource "aws_nat_gateway" "main" {
  allocation_id = "eipalloc-12345678"
  subnet_id     = "subnet-12345678"
}