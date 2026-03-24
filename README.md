<!-- BEGIN_TF_DOCS -->

## Inputs

| Name   | Description                                                                                                                                                                                                                                                                                                                                                                                                                | Type                                                                                                                                                                                                                                                                                                                                                                                                                                                   | Default | Required |
| ------ | -------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ | ------- | :------: |
| policy | Structured SPF policy. Common mechanisms are modeled explicitly: - includes => include:<domain> - ip4_cidrs => ip4:<cidr> - ip6_cidrs => ip6:<cidr> - include_a => bare 'a' - a_domains => a:<domain> - include_mx => bare 'mx' - mx_domains => mx:<domain> - exists => exists:<domain-spec> - ptr_domains => ptr:<domain> - exp => exp=<domain-spec> - redirect => redirect=<domain> - all_qualifier => one of +, -, ~, ? | `object({ includes = optional(list(string), []) ip4_cidrs = optional(list(string), []) ip6_cidrs = optional(list(string), []) include_a = optional(bool, false) a_domains = optional(list(string), []) include_mx = optional(bool, false) mx_domains = optional(list(string), []) exists = optional(list(string), []) ptr_domains = optional(list(string), []) exp = optional(string) redirect = optional(string) all_qualifier = optional(string) })` | `{}`    |    no    |

## Outputs

| Name  | Description                 |
| ----- | --------------------------- |
| value | Rendered SPF policy string. |

## Requirements

| Name      | Version  |
| --------- | -------- |
| terraform | >=1.14.0 |

<!-- END_TF_DOCS -->
