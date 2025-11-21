resource "google_compute_network" "my-vpc-custom-nw" {
  name                    = "${local.name}-vpc"
  auto_create_subnetworks = false
}


resource "google_compute_subnetwork" "my-sub-net" {
  name          = "${local.name}-${var.location}-subnet"
  region        = var.location
  ip_cidr_range = "10.128.0.0/20"
  network       = google_compute_network.my-vpc-custom-nw.id
}
