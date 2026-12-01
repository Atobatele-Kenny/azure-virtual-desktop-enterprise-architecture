variable "name_prefix" {
  type = string
}
variable "location" {
  type = string
}
variable "resource_group_name" {
  type = string
}
variable "subnet_id" {
  type = string
}
variable "host_pool_id" {
  type = string
}
variable "host_count" {
  type = number
}
variable "vm_size" {
  type = string
}
variable "local_admin_username" {
  type = string
}
variable "local_admin_password" {
  type      = string
  sensitive = true
}
variable "host_pool_registration_token" {
  type      = string
  sensitive = true
}
variable "tags" {
  type = map(string)
}