variable "proxmox_api_url" {
  default = "https://[REDACTED]:8006/json/"
}

variable "proxmox_api_token_id" {
  default = "[REDACTED]"
}

variable "proxmox_api_token_secret" {
  default = "[REDACTED]"
}

variable "target-node" {
  default = "proxmox"
}