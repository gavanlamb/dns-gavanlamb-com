variable "provider_role_arn" {
  type = string
}
variable "parent_provider_role_arn" {
  type    = string
  default = ""
}
variable "environment" {
  type = string
}

variable "name" {
  type = string
}

variable "add_nameservers_to_parent" {
  type    = bool
  default = false
}
variable "parent_zone_name" {
  type     = string
  default  = null
  nullable = true
}

variable "a_records" {
  default     = []
  type        = list(
    object({
      name    = string
      ttl     = number
      records = list(string)
    })
  )
}
variable "aaaa_records" {
  default     = []
  type        = list(
    object({
      name    = string
      ttl     = number
      records = list(string)
    })
  )
}
variable "caa_records" {
  default     = []
  type        = list(
    object({
      name    = string
      ttl     = number
      records = list(string)
    })
  )
}
variable "cname_records" {
  default     = []
  type        = list(
    object({
      name    = string
      ttl     = number
      records = list(string)
    })
  )
}
variable "ds_records" {
  default     = []
  type        = list(
    object({
      name    = string
      ttl     = number
      records = list(string)
    })
  )
}
variable "mx_records" {
  default     = []
  type        = list(
    object({
      name    = string
      ttl     = number
      records = list(string)
    })
  )
}
variable "naptr_records" {
  default     = []
  type        = list(
    object({
      name    = string
      ttl     = number
      records = list(string)
    })
  )
}
variable "ns_records" {
  default     = []
  type        = list(
    object({
      name    = string
      ttl     = number
      records = list(string)
    })
  )
}
variable "ptr_records" {
  default     = []
  type        = list(
    object({
      name    = string
      ttl     = number
      records = list(string)
    })
  )
}
variable "spf_records" {
  default     = []
  type        = list(
    object({
      name    = string
      ttl     = number
      records = list(string)
    })
  )
}
variable "soa_records" {
  default     = []
  type        = list(
    object({
      name    = string
      ttl     = number
      records = list(string)
    })
  )
}
variable "srv_records" {
  default     = []
  type        = list(
    object({
      name    = string
      ttl     = number
      records = list(string)
    })
  )
}
variable "txt_records" {
  default     = []
  type        = list(
    object({
      name    = string
      ttl     = number
      records = list(string)
    })
  )
}
