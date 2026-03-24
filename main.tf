locals {
  spf_include_terms = [
    for v in try(var.policy.includes, []) :
    "include:${trimspace(v)}"
    if trimspace(v) != ""
  ]

  spf_ip4_terms = [
    for v in try(var.policy.ip4_cidrs, []) :
    "ip4:${trimspace(v)}"
    if trimspace(v) != ""
  ]

  spf_ip6_terms = [
    for v in try(var.policy.ip6_cidrs, []) :
    "ip6:${trimspace(v)}"
    if trimspace(v) != ""
  ]

  spf_a_terms = concat(
    try(var.policy.include_a, false) ? ["a"] : [],
    [
      for v in try(var.policy.a_domains, []) :
      "a:${trimspace(v)}"
      if trimspace(v) != ""
    ]
  )

  spf_mx_terms = concat(
    try(var.policy.include_mx, false) ? ["mx"] : [],
    [
      for v in try(var.policy.mx_domains, []) :
      "mx:${trimspace(v)}"
      if trimspace(v) != ""
    ]
  )

  spf_exists_terms = [
    for v in try(var.policy.exists, []) :
    "exists:${trimspace(v)}"
    if trimspace(v) != ""
  ]

  spf_ptr_terms = [
    for v in try(var.policy.ptr_domains, []) :
    "ptr:${trimspace(v)}"
    if trimspace(v) != ""
  ]

  spf_exp_term = (
    try(var.policy.exp, null) != null && trimspace(var.policy.exp) != ""
  ) ? ["exp=${trimspace(var.policy.exp)}"] : []

  spf_terminal_term = (
    try(var.policy.redirect, null) != null && trimspace(var.policy.redirect) != ""
  ) ? "redirect=${trimspace(var.policy.redirect)}" : "${coalesce(try(var.policy.all_qualifier, null), "~")}all"

  spf_terms = distinct(concat(
    ["v=spf1"],
    local.spf_ip4_terms,
    local.spf_ip6_terms,
    local.spf_a_terms,
    local.spf_mx_terms,
    local.spf_include_terms,
    local.spf_exists_terms,
    local.spf_ptr_terms,
    local.spf_exp_term,
    [local.spf_terminal_term]
  ))

  value = join(" ", local.spf_terms)
}
