variable "project_id" {
  description = "GCP project ID where the cluster will be created."
  type        = string
}

variable "env" {
  description = "Environment name. Use 'prod' to enable deletion protection."
  type        = string
  default     = "dev"
}

variable "name" {
  description = "GKE Autopilot cluster name."
  type        = string
}

variable "location" {
  description = "Cluster region (e.g. us-central1) or zone (e.g. us-central1-a)."
  type        = string
}

variable "network" {
  description = "Name or self link of the existing VPC network."
  type        = string
}

variable "subnetwork" {
  description = "Name or self link of the existing subnet."
  type        = string
}

variable "description" {
  description = "Human-readable description of the cluster purpose."
  type        = string
  default     = ""
}

variable "resource_labels" {
  description = "Labels applied to the cluster resource."
  type        = map(string)
  default     = {}
}

variable "ip_allocation_policy" {
  description = "Pod and service IP allocation. Provide secondary range names or explicit CIDRs."
  type = object({
    cluster_secondary_range_name  = optional(string)
    services_secondary_range_name = optional(string)
    cluster_ipv4_cidr_block       = optional(string)
    services_ipv4_cidr_block      = optional(string)
    stack_type                    = optional(string)
    additional_pod_ranges_config = optional(object({
      pod_range_names = list(string)
    }))
  })
  default = null
}

variable "private_cluster_config" {
  description = "Private cluster configuration for nodes and control plane endpoint."
  type = object({
    enable_private_nodes        = optional(bool)
    enable_private_endpoint     = optional(bool)
    master_ipv4_cidr_block      = optional(string)
    private_endpoint_subnetwork = optional(string)
    master_global_access_config = optional(object({
      enabled = optional(bool)
    }))
  })
  default = {
    enable_private_nodes    = true
    enable_private_endpoint = true
    master_global_access_config = {
      enabled = true
    }
  }
}

variable "control_plane_endpoints_config" {
  description = "Control plane DNS and IP endpoint settings."
  type = object({
    dns_endpoint_config = optional(object({
      allow_external_traffic = optional(bool)
    }))
    ip_endpoints_config = optional(object({
      enabled = optional(bool)
    }))
  })
  default = null
}

variable "master_authorized_networks" {
  description = "CIDR blocks authorized for IP-based control plane access. Not required when using DNS-only access."
  type = list(object({
    display_name = string
    cidr_block   = string
  }))
  default = []
}

variable "release_channel" {
  description = "GKE release channel (RAPID, REGULAR, STABLE, or EXTENDED)."
  type = object({
    channel = optional(string)
  })
  default = {
    channel = "REGULAR"
  }
}

variable "logging_config" {
  description = "GKE components to enable logging for."
  type = object({
    enable_components = optional(list(string))
  })
  default = {
    enable_components = ["SYSTEM_COMPONENTS", "WORKLOADS"]
  }
}

variable "monitoring_config" {
  description = "GKE components to enable metrics for."
  type = object({
    enable_components = optional(list(string))
  })
  default = {
    enable_components = ["SYSTEM_COMPONENTS"]
  }
}

variable "cost_management_config" {
  description = "Enable GKE Cost Management for per-namespace and per-label cost attribution."
  type = object({
    enabled = optional(bool)
  })
  default = {
    enabled = true
  }
}

variable "security_posture_config" {
  description = "GKE Security Posture mode and vulnerability scanning level."
  type = object({
    mode               = optional(string)
    vulnerability_mode = optional(string)
  })
  default = {
    mode               = "BASIC"
    vulnerability_mode = "VULNERABILITY_BASIC"
  }
}

variable "service_external_ips_config" {
  description = "Whether Services are allowed to use external IPs. Disabled by default."
  type = object({
    enabled = optional(bool)
  })
  default = {
    enabled = false
  }
}

variable "maintenance_policy" {
  description = "Cluster maintenance window and exclusion configuration."
  type = object({
    daily_maintenance_window = optional(object({
      start_time = optional(string)
    }))
    recurring_window = optional(object({
      start_time = optional(string)
      end_time   = optional(string)
      recurrence = optional(string)
    }))
    maintenance_exclusion = optional(list(object({
      exclusion_name = optional(string)
      start_time     = optional(string)
      end_time       = optional(string)
      exclusion_options = optional(object({
        scope = optional(string)
      }))
    })))
  })
  default = {
    daily_maintenance_window = {
      start_time = "05:00"
    }
  }
}

variable "node_pool_auto_config" {
  description = "Autopilot node pool configuration for kubelet, cgroup mode, and network tags."
  type = object({
    node_kubelet_config = optional(object({
      insecure_kubelet_readonly_port_enabled = optional(bool)
    }))
    resource_manager_tags = optional(map(string))
    network_tags = optional(object({
      tags = optional(list(string))
    }))
    linux_node_config = optional(object({
      cgroup_mode = optional(string)
    }))
  })
  default = {
    node_kubelet_config = {
      insecure_kubelet_readonly_port_enabled = false
    }
    linux_node_config = {
      cgroup_mode = "CGROUP_MODE_V2"
    }
  }
}

variable "gateway_api_config" {
  description = "Gateway API channel. Set to { channel = 'CHANNEL_STANDARD' } to enable."
  type = object({
    channel = string
  })
  default = null
}

variable "addons_config" {
  description = "Optional add-ons: Filestore CSI driver, GKE Backup agent, and Ray operator."
  type = object({
    gcp_filestore_csi_driver_config = optional(object({
      enabled = optional(bool)
    }))
    gke_backup_agent_config = optional(object({
      enabled = optional(bool)
    }))
    ray_operator_config = optional(object({
      enabled = optional(bool)
      ray_cluster_logging_config = optional(object({
        enabled = optional(bool)
      }))
      ray_cluster_monitoring_config = optional(object({
        enabled = optional(bool)
      }))
    }))
  })
  default = null
}

variable "database_encryption" {
  description = "Application-layer secret encryption using a CMEK KMS key."
  type = object({
    state    = optional(string)
    key_name = optional(string)
  })
  default = null
}

variable "timeouts" {
  description = "Terraform operation timeouts for cluster create, update, and delete."
  type = object({
    create = optional(string)
    update = optional(string)
    delete = optional(string)
  })
  default = {
    create = "45m"
    update = "45m"
    delete = "45m"
  }
}
