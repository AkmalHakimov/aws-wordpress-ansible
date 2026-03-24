locals {
  wp_container_definitions = templatefile("${path.module}/task-definitions/wordpress.json", {
    db_host     = aws_db_instance.db.endpoint
    db_name     = var.db_name
    db_user     = var.db_user
    db_password = var.db_password
    region      = var.region
  })
}