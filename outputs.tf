output "vpc_id" {
  value = aws_vpc.main.id
}

output "public_subnets_ids" {
  value = [for s in aws_subnet.public : s.id]
}

output "private_app_subnets_ids" {
  value = [for s in aws_subnet.private_app : s.id]
}

output "load_balancer_arn" {
  value = aws_lb.app_alb.arn
}

output "load_balancer_dns" {
  value = aws_lb.app_alb.dns_name
}

output "nat_gateway_id" {
  value = aws_nat_gateway.nat.id
}

output "internet_gateway_id" {
  value = aws_internet_gateway.igw.id
}
