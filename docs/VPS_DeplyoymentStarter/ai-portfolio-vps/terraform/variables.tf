variable "hcloud_token" { type = string; sensitive = true }
variable "ssh_public_key" { type = string }
variable "ssh_allowed_cidrs" { type = list(string); description = "Trusted admin IPs only, e.g. ["203.0.113.5/32"]" }
variable "server_type" { type = string; default = "cpx31" }
variable "location" { type = string; default = "ash" }
variable "image" { type = string; default = "ubuntu-24.04" }
variable "hostname" { type = string; default = "ai-portfolio" }
