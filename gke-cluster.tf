resource "google_container_cluster" "gke" {
  name     = "${local.name}-gke"
  location = "us-central1-f"

  # We can't create a cluster with no node pool defined, but we want to only use
  # separately managed node pools. So we create the smallest possible default
  # node pool and immediately delete it.
  remove_default_node_pool = true
  initial_node_count       = 1
  #network
  network             = google_compute_network.my-vpc-custom-nw.self_link
  subnetwork          = google_compute_subnetwork.my-sub-net.self_link
  deletion_protection = false
}