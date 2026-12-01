variable "subscription_id" {
  type        = string
  description = "Your own approved Azure subscription ID"
}

variable "location" {
  type    = string
  default = "uksouth"
}

variable "name_prefix" {
  type    = string
  default = "avd-eng-ref-dev"
}

variable "vnet_cidr" {
  type    = string
  default = "10.88.0.0/16"
}

variable "subnet_cidr" {
  type    = string
  default = "10.88.10.0/24"
}

variable "max_session_limit" {
  type    = number
  default = 8

  validation {
    condition     = var.max_session_limit > 0 && var.max_session_limit <= 40
    error_message = "Choose a positive concurrency limit not exceeding 40 for this reference."
  }
}

variable "enable_session_hosts" {
  type    = bool
  default = false
}

variable "host_count" {
  type    = number
  default = 1

  validation {
    condition     = var.host_count >= 1 && var.host_count <= 3
    error_message = "Reference environment supports 1 to 3 hosts."
  }
}

variable "vm_size" {
  type    = string
  default = "Standard_D4s_v5"
}

variable "local_admin_username" {
  type    = string
  default = "avdlocaladmin"
}

variable "local_admin_password" {
  type      = string
  default   = null
  sensitive = true
  nullable  = true
}

variable "host_pool_registration_token" {
  type      = string
  default   = null
  sensitive = true
  nullable  = true
}

variable "tags" {
  type = map(string)

  default = {
    project     = "avd-enterprise-reference"
    environment = "dev"
    owner       = "personal-lab"
  }
}
