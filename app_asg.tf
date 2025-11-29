resource "aws_autoscaling_group" "app_asg" {
  name                = "app-asg"
  max_size            = 2
  min_size            = 1
  desired_capacity    = 1
  vpc_zone_identifier = [for s in aws_subnet.private_app : s.id]

  launch_template {
    id      = aws_launch_template.app.id
    version = "$Latest"
  }

  target_group_arns = [aws_lb_target_group.tg.arn]

  tag {
    key                 = "Name"
    value               = "app-server"
    propagate_at_launch = true
  }
}
