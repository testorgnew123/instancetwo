# Configure the Google Cloud provider
terraform {
  required_providers {
    google = {
      source  = "hashicorp/google"
      version = "6.8.0"
    }
  }
}

provider "google" {
  project = "learngcp-484115"
  region  = "us-central1-a"
  zone    = "us-central1"
}

resource "google_compute_instance" "computeone"{
  name = "instancetwo"
  machine_type = "e2-medium"
  zone = "us-central1-a"
    boot_disk {
    initialize_params {
      image = "ubuntu-minimal-2204-jammy-v20251217"
    }
  }
    network_interface{
    network = "resource:default/secondvpc"
    access_config {}
  }
}

# Output the public IP address of the VM
output "vm_public_ip" {
  value = google_compute_instance.computeone.network_interface[0].access_config[0].nat_ip
}