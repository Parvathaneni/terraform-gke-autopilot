# ─── Required ────────────────────────────────────────────────────────────────

project_id = "my-gcp-project"
env        = "dev"
name       = "gke-autopilot-dev"
location   = "us-central1"

# Existing VPC network and subnet. The subnet must have two secondary ranges:
# one for pods and one for services (used in ip_allocation_policy below).
network    = "my-vpc"
subnetwork = "my-vpc-subnet-usc1"

# ─── Cluster identity ────────────────────────────────────────────────────────

description = "Private GKE Autopilot cluster for dev workloads"

resource_labels = {
  environment = "dev"
  managed_by  = "terraform"
  workload    = "gke-autopilot"
}

# ─── Networking ──────────────────────────────────────────────────────────────

# Use secondary range names from the subnet.
# Alternatively, set cluster_ipv4_cidr_block and services_ipv4_cidr_block
# to let GKE create the ranges automatically.
ip_allocation_policy = {
  cluster_secondary_range_name  = "gke-pods"
  services_secondary_range_name = "gke-services"
}

# Private nodes, private endpoint. master_global_access_config lets the
# control plane be reached from other regions via internal IP.
private_cluster_config = {
  enable_private_nodes    = true
  enable_private_endpoint = true
  master_global_access_config = {
    enabled = true
  }
}

# DNS-only control plane access: no public or private IP endpoints exposed.
# Remove or change ip_endpoints_config to re-enable IP-based access and
# then add master_authorized_networks below.
control_plane_endpoints_config = {
  dns_endpoint_config = {
    allow_external_traffic = true
  }
  ip_endpoints_config = {
    enabled = false
  }
}

# Uncomment and populate when ip_endpoints_config.enabled = true.
# master_authorized_networks = [
#   {
#     display_name = "vpc-subnet"
#     cidr_block   = "10.0.0.0/24"
#   },
#   {
#     display_name = "vpn-office"
#     cidr_block   = "203.0.113.10/32"
#   }
# ]

# ─── Release and upgrades ────────────────────────────────────────────────────

release_channel = {
  channel = "REGULAR"
}

# ─── Observability ───────────────────────────────────────────────────────────

logging_config = {
  enable_components = ["SYSTEM_COMPONENTS", "WORKLOADS"]
}

monitoring_config = {
  enable_components = ["SYSTEM_COMPONENTS"]
}

# ─── Cost, security, and networking policy ───────────────────────────────────

cost_management_config = {
  enabled = true
}

security_posture_config = {
  mode               = "BASIC"
  vulnerability_mode = "VULNERABILITY_BASIC"
}

service_external_ips_config = {
  enabled = false
}

# ─── Maintenance ─────────────────────────────────────────────────────────────

# Daily window at 05:00 UTC. Switch to recurring_window for finer control.
maintenance_policy = {
  daily_maintenance_window = {
    start_time = "05:00"
  }
}

# Example recurring window (uncomment to use instead of daily window):
# maintenance_policy = {
#   recurring_window = {
#     start_time = "2024-01-01T05:00:00Z"
#     end_time   = "2024-01-01T09:00:00Z"
#     recurrence = "FREQ=WEEKLY;BYDAY=SA,SU"
#   }
# }

# ─── Node pool defaults ──────────────────────────────────────────────────────

node_pool_auto_config = {
  node_kubelet_config = {
    insecure_kubelet_readonly_port_enabled = false
  }
  linux_node_config = {
    cgroup_mode = "CGROUP_MODE_V2"
  }
}

# ─── Optional add-ons ────────────────────────────────────────────────────────

# Uncomment to enable the Gateway API (required for Gateway resources in K8s).
# gateway_api_config = {
#   channel = "CHANNEL_STANDARD"
# }

# Uncomment to enable optional add-ons.
# addons_config = {
#   gcp_filestore_csi_driver_config = {
#     enabled = true
#   }
#   gke_backup_agent_config = {
#     enabled = true
#   }
# }

# Uncomment to enable application-layer secret encryption with a KMS key.
# database_encryption = {
#   state    = "ENCRYPTED"
#   key_name = "projects/my-gcp-project/locations/us-central1/keyRings/my-ring/cryptoKeys/my-key"
# }

# ─── Timeouts ────────────────────────────────────────────────────────────────

timeouts = {
  create = "45m"
  update = "45m"
  delete = "45m"
}
