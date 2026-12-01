variable "name_prefix" {
  type = string
}
variable "location" {
  type = string
}
variable "resource_group_name" {
  type = string
}
variable "max_session_limit" {
  type = number
}
variable "tags" {
  type = map(string)
}