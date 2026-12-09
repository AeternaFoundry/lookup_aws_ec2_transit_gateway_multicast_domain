variable "ec2_transit_gateway_multicast_domain_lookup" {
  description = <<EOT
Map of ec2_transit_gateway_multicast_domain_lookup, attributes below
Optional:
    - region
    - tags
    - transit_gateway_multicast_domain_id
    - filter (block):
        - name (required)
        - values (required)
    - timeouts (block):
        - read (optional)
EOT

  type = map(object({
    region                              = optional(string)
    tags                                = optional(map(string))
    transit_gateway_multicast_domain_id = optional(string)
    filter = optional(list(object({
      name   = string
      values = set(string)
    })))
    timeouts = optional(object({
      read = optional(string)
    }))
  }))
}

