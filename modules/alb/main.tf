resource "aws_lb" "my_alb" {
    name = var.alb_name
    internal = false
    load_balancer_type = "application"
    security_groups = var.lb_sg_ids
    subnets = var.public_subnet_ids

    tags = {
      Name = var.alb_name
    }
  
}

resource "aws_lb_target_group" "my_tg" {
    name = var.tg_name
    port = var.target_port
    protocol = "HTTP"
    vpc_id = var.vpc_id
    target_type = "instance"
    health_check {
    path                = "/hello-web-app/hello"
    protocol            = "HTTP"
    matcher             = "200"
    interval            = 30
    unhealthy_threshold = 2
    healthy_threshold   = 3
  }
  
}
resource "aws_lb_listener" "alb_listner" {
        load_balancer_arn = aws_lb.my_alb.arn 
        port = 80
        protocol = "HTTP"
        default_action {
          type = "forward"
          target_group_arn = aws_lb_target_group.my_tg.arn

        }
}