output "cluster_name" {
  description = "Name of the GKE Autopilot cluster."
  value       = module.gke_autopilot.cluster_name
}

output "cluster_id" {
  description = "Full resource ID of the cluster."
  value       = module.gke_autopilot.cluster_id
}

output "location" {
  description = "Region or zone where the cluster was created."
  value       = module.gke_autopilot.location
}

output "endpoint" {
  description = "Private control plane IP endpoint. Sensitive."
  value       = module.gke_autopilot.endpoint
  sensitive   = true
}

output "endpoint_dns" {
  description = "DNS endpoint for the control plane."
  value       = module.gke_autopilot.endpoint_dns
}

output "ca_certificate" {
  description = "Base64-encoded cluster CA certificate. Sensitive."
  value       = module.gke_autopilot.ca_certificate
  sensitive   = true
}

output "master_version" {
  description = "Current GKE control plane version."
  value       = module.gke_autopilot.master_version
}

output "node_locations" {
  description = "Zones used by Autopilot nodes."
  value       = module.gke_autopilot.node_locations
}
