variable "name" {
  type = string
}

variable "resource_group_name" {
  type = string
}

variable "location" {
  type = string
}

variable "size" {
  type = string
}

variable "admin_username" {
  type = string
}

variable "admin_password" {
  type = string
}


variable "publisher" {
  type = string
}

variable "offer" {
  type = string
}

variable "sku" {
  type = string
}


variable "nic_name" {
  type = string
}

variable "nic_ip_config_name" {
  type = string
}

variable "subnet_id" {
  type = string
}

variable "public_ip_id" {
  type    = string
  default = ""  # optional
}
