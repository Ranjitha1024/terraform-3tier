resource "aws_launch_template" "app" {
  name_prefix   = "app-lt-"
  image_id      = "ami-0cca134ec43cf708f"
  instance_type = "t3.micro"
  key_name      = "newkeypair"

  user_data = <<-EOF
    #!/bin/bash
    sudo yum install -y httpd
    echo "Hello from App Tier" > /var/www/html/index.html
    systemctl start httpd
  EOF

  network_interfaces {
    associate_public_ip_address = true
    security_groups             = [aws_security_group.app_sg.id]
  }

  lifecycle {
    create_before_destroy = true
    ignore_changes        = [user_data]
  }
}
