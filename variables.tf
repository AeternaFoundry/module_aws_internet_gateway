variable "internet_gateways" {
  description = <<EOT
Map of internet_gateways, attributes below
Optional:
    - region
    - tags
    - tags_all
    - vpc_id
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - update (optional)
EOT

  type = map(object({
    region   = optional(string)
    tags     = optional(map(string))
    tags_all = optional(map(string))
    vpc_id   = optional(string)
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      update = optional(string)
    }))
  }))
}

