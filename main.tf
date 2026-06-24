module "gke_autopilot" {
  source = "../../modules/gkeautopilot"

  project_id = var.project_id
  env        = var.env
  name       = var.name
  location   = var.location

  network    = var.network
  subnetwork = var.subnetwork

  description     = var.description
  resource_labels = var.resource_labels

  ip_allocation_policy = var.ip_allocation_policy

  private_cluster_config         = var.private_cluster_config
  control_plane_endpoints_config = var.control_plane_endpoints_config
  master_authorized_networks     = var.master_authorized_networks

  release_channel     = var.release_channel
  logging_config      = var.logging_config
  monitoring_config   = var.monitoring_config

  cost_management_config      = var.cost_management_config
  security_posture_config     = var.security_posture_config
  service_external_ips_config = var.service_external_ips_config

  maintenance_policy   = var.maintenance_policy
  node_pool_auto_config = var.node_pool_auto_config

  gateway_api_config = var.gateway_api_config
  addons_config      = var.addons_config
  database_encryption = var.database_encryption

  timeouts = var.timeouts
}
