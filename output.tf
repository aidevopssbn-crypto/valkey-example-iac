output "elasticache_cluster_id" {
  value = aws_elasticache_cluster.this.cluster_id
}

output "primary_endpoint_address" {
  value = aws_elasticache_cluster.this.cache_nodes[0].address
}

output "port_number" {
  value = aws_elasticache_cluster.this.port
}

output "vpc_id" {
  value = aws_vpc.this.id
}

output "subnet_id" {
  value = aws_subnet.this.id
}