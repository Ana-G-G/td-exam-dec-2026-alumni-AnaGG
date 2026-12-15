resource "google_container_cluster" "primary" {
  name     = "ana-g-g-td2026"
  location = "europe-west4"

  remove_default_node_pool = true
  initial_node_count       = 1
  deletion_protection = false

  network    = "default"
  subnetwork = "default"
}

resource "google_container_node_pool" "primary_nodes" {
  name       = "${var.gcp-cluster-name}-node-pool"
  cluster    = google_container_cluster.primary.name
  location   = "europe-west4"
  node_count = 2

  node_config {
    machine_type = "e2-small"
    disk_size_gb = "20"
    oauth_scopes = [
      "https://www.googleapis.com/auth/cloud-platform",
    ]
  }
}

