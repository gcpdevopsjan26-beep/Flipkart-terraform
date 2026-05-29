resource "google_compute_instance" "default" {
  name         = var.instance_name
  machine_type = var.machine_type_name
  zone         = "us-central1-a"


  boot_disk {
    initialize_params {
      image = data.google_compute_image.ubuntu.self_link
      size = var.disk_size
      labels = {
        my_label = "value"
      }
    }
  }

  network_interface {
    network = "default"

    access_config {
      // Ephemeral public IP
    }
  }
}


data "google_compute_image" "ubuntu" {
  family  = "ubuntu-2204-lts"
  project = "ubuntu-os-cloud"
}

resource "google_compute_network" "vpc" {
  name                    = "test"
  auto_create_subnetworks = false
}

new line
