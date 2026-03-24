# variables.tf
variable "policy" {
  description = <<-EOT
    Structured SPF policy.

    Common mechanisms are modeled explicitly:
    - includes       => include:<domain>
    - ip4_cidrs      => ip4:<cidr>
    - ip6_cidrs      => ip6:<cidr>
    - include_a      => bare 'a'
    - a_domains      => a:<domain>
    - include_mx     => bare 'mx'
    - mx_domains     => mx:<domain>
    - exists         => exists:<domain-spec>
    - ptr_domains    => ptr:<domain>
    - exp            => exp=<domain-spec>
    - redirect       => redirect=<domain>
    - all_qualifier  => one of +, -, ~, ?
  EOT

  type = object({
    includes      = optional(list(string), [])
    ip4_cidrs     = optional(list(string), [])
    ip6_cidrs     = optional(list(string), [])
    include_a     = optional(bool, false)
    a_domains     = optional(list(string), [])
    include_mx    = optional(bool, false)
    mx_domains    = optional(list(string), [])
    exists        = optional(list(string), [])
    ptr_domains   = optional(list(string), [])
    exp           = optional(string)
    redirect      = optional(string)
    all_qualifier = optional(string)
  })

  default = {}

  validation {
    condition = (
      try(var.policy.all_qualifier, null) == null ||
      contains(["+", "-", "~", "?"], var.policy.all_qualifier)
    )
    error_message = "spf_policy.all_qualifier must be one of: +, -, ~, ?"
  }

  validation {
    condition = !(
      try(var.policy.redirect, null) != null &&
      try(var.policy.all_qualifier, null) != null
    )
    error_message = "spf_policy.redirect and spf_policy.all_qualifier are mutually exclusive."
  }

  validation {
    condition = (
      length(try(var.policy.includes, [])) +
      (try(var.policy.include_a, false) ? 1 : 0) +
      length(try(var.policy.a_domains, [])) +
      (try(var.policy.include_mx, false) ? 1 : 0) +
      length(try(var.policy.mx_domains, [])) +
      length(try(var.policy.exists, [])) +
      length(try(var.policy.ptr_domains, [])) +
      (try(var.policy.redirect, null) != null ? 1 : 0)
    ) <= 10
    error_message = "Direct SPF DNS-lookup-causing terms exceed 10. Reduce include/a/mx/exists/ptr/redirect usage."
  }
}
