resource "aws_db_instance" "strapi_db" {
      allocated_storage    = 20
        engine               = "postgres"
          instance_class       = "db.t2.micro"
            name                 = var.db_name
              username             = var.db_username
                password             = var.db_password
                  skip_final_snapshot  = true
                    publicly_accessible  = true
                      vpc_security_group_ids = [aws_security_group.db_sg.id]
}
