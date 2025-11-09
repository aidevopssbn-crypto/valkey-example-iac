output "elasticache_cluster_id" {
  value = aws_elasticache_cluster.valkey_cluster.cluster_id
}

output "primary_endpoint_address" {
  value = aws_elasticache_cluster.valkey_cluster.cache_nodes[0].address
}

output "port_number" {
  value = aws_elasticache_cluster.valkey_cluster.port
}

output "vpc_id" {
  value = aws_vpc.valkey_vpc.id
}

output "subnet_id" {
  value = aws_subnet.valkey_public_subnet.id
}