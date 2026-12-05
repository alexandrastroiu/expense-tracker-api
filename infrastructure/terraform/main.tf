
# SSH public key
resource "digitalocean_ssh_key" "deployment" {
  name       = "expense-manager-deployment"
  public_key = file(pathexpand(var.ssh_public_key_path))
}

# Provision the virtual machine
resource "digitalocean_droplet" "app" {
  name     = "expense-manager"
  region   = var.region
  size     = var.droplet_size
  image    = "ubuntu-24-04-x64"

  ssh_keys = [
    digitalocean_ssh_key.deployment.fingerprint
  ]

  user_data = file("${path.module}/cloud-init.yaml")
}

# Configure the cloud firewall
resource "digitalocean_firewall" "app" {
  name = "expense-manager-firewall"

  droplet_ids = [
    digitalocean_droplet.app.id
  ]

  # SSH
  inbound_rule {
    protocol         = "tcp"
    port_range       = "22"
    source_addresses = [var.ssh_allowed_cidr]
  }

  # HTTP
  inbound_rule {
    protocol         = "tcp"
    port_range       = "80"
    source_addresses = ["0.0.0.0/0"]
  }

  # HTTPS
  inbound_rule {
    protocol         = "tcp"
    port_range       = "443"
    source_addresses = ["0.0.0.0/0"]
  }

  # Allow outbound TCP traffic
  outbound_rule {
    protocol              = "tcp"
    port_range            = "1-65535"
    destination_addresses = ["0.0.0.0/0"]
  }

  # Allow outbound UDP traffic
  outbound_rule {
    protocol              = "udp"
    port_range            = "1-65535"
    destination_addresses = ["0.0.0.0/0"]
  }

  # Allow ICMP
  outbound_rule {
    protocol              = "icmp"
    destination_addresses = ["0.0.0.0/0"]
  }
}
