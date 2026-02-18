resource "aws_alb" "webserver_load_balancer" {
  name               = "webserver-load-balancer"
  internal           = false
  load_balancer_type = "application"
  security_groups    = var.lb_security_group
  subnets            = [for subnet in var.lb_subnets : subnet]
}

resource "aws_lb_listener" "webserver_listener" {
  load_balancer_arn = aws_alb.webserver_load_balancer.arn
  port              = "80"
  protocol          = "HTTP"
  
  default_action {
    type             = "forward"
    target_group_arn = aws_lb_target_group.webserver_target.arn
  }
}

resource "aws_lb_target_group" "webserver_target" {
  name     = "webserver-target"
  port     = 80
  protocol = "HTTP"
  vpc_id   = var.vpc_id
}

output "target_group" {
  value = aws_lb_target_group.webserver_target.id
  
}


resource "local_file" "alb_dns_file" {
  content  = aws_alb.webserver_load_balancer.dns_name
  filename = "${path.module}/alb_dns.txt"
}
