resource "hcloud_ssh_key" "admin" { name = "${var.hostname}-admin"; public_key = var.ssh_public_key }
resource "hcloud_firewall" "web" {
 name = "${var.hostname}-firewall"
 rule { direction = "in"; protocol = "tcp"; port = "22"; source_ips = var.ssh_allowed_cidrs }
 rule { direction = "in"; protocol = "tcp"; port = "80"; source_ips = ["0.0.0.0/0", "::/0"] }
 rule { direction = "in"; protocol = "tcp"; port = "443"; source_ips = ["0.0.0.0/0", "::/0"] }
}
resource "hcloud_server" "portfolio" {
 name = var.hostname
 server_type = var.server_type
 image = var.image
 location = var.location
 ssh_keys = [hcloud_ssh_key.admin.id]
 firewall_ids = [hcloud_firewall.web.id]
 user_data = file("${path.module}/cloud-init.yaml")
 public_net { ipv4_enabled = true; ipv6_enabled = true }
 labels = { project = "ai-portfolio"; environment = "production" }
}
output "ipv4" { value = hcloud_server.portfolio.ipv4_address }
