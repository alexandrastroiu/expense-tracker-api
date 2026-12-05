output "droplet_ip" {
  description = "Public IP address of the application server"
  value       = digitalocean_droplet.app.ipv4_address
}

output "ssh_command" {
  description = "Command for connecting to the VM"
  value       = "ssh -i ~/.ssh/expense-manager-do deploy@${digitalocean_droplet.app.ipv4_address}"
}