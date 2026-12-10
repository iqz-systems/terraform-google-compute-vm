mock_provider "google" {
  mock_data "google_project" {
    defaults = {
      project_id = "test-project"
    }
  }

  mock_data "google_compute_image" {
    defaults = {
      self_link = "https://www.googleapis.com/compute/v1/projects/ubuntu-os-cloud/global/images/ubuntu-test"
    }
  }
}

variables {
  project_region        = "us-east1"
  instance_name         = "vm-test"
  instance_zone         = "us-east1-b"
  service_account_email = "vm-sa@test-project.iam.gserviceaccount.com"
  network_tags          = []
  labels = {
    app         = "test-app"
    environment = "dev"
    managed_by  = "terraform"
    repository  = "iqz-systems_terraform-google-compute-vm"
    module      = "terraform-google-compute-vm"
  }
}

run "labels_reach_every_resource_with_image" {
  command = plan

  variables {
    instance_image = {
      family  = "ubuntu-2404-lts-amd64"
      project = "ubuntu-os-cloud"
    }
    create_static_ip = true
  }

  assert {
    condition     = google_compute_instance.instance.labels == var.labels
    error_message = "The instance must carry the labels passed in."
  }

  assert {
    condition     = google_compute_address.instance_ip[0].labels == var.labels
    error_message = "The static IP address must carry the labels passed in."
  }

  assert {
    condition     = google_compute_instance.instance.boot_disk[0].initialize_params[0].labels == var.labels
    error_message = "The boot disk created from instance_image must carry the labels passed in."
  }
}

run "source_disk_has_no_initialize_params" {
  command = plan

  variables {
    source_disk = "existing-disk"
  }

  assert {
    condition     = google_compute_instance.instance.labels == var.labels
    error_message = "The instance must carry the labels passed in."
  }

  assert {
    condition     = length(google_compute_instance.instance.boot_disk[0].initialize_params) == 0
    error_message = "A caller-owned source_disk must not get initialize_params."
  }

  assert {
    condition     = length(google_compute_address.instance_ip) == 0
    error_message = "No static IP address is created by default."
  }
}
