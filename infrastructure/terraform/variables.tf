variable "region" {
  description = "DigitalOcean region"
  type        = string
  default     = "fra1"
}

variable "droplet_size" {
  description = "Droplet size"
  type        = string
  default     = "s-1vcpu-2gb"
}

variable "ssh_public_key_path" {
  description = "Path to the SSH public key"
  type        = string
  default     = "~/.ssh/expense-manager-do.pub"
}

variable "ssh_allowed_cidr" {
  description = "IPv4 CIDR allowed to connect over SSH"
  type        = string
}