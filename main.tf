resource "mgc_network_security_groups" "this" {
  count                 = var.create ? 1 : 0
  name                  = var.name
  description           = var.description
  disable_default_rules = var.disable_default_rules
}

resource "terraform_data" "validate_rules" {
  lifecycle {
    precondition {
      condition     = length(var.rules) == length(distinct(var.rules))
      error_message = "Erro: Foram encontradas regras de segurança idênticas na variável 'rules'. Por favor, remova as duplicatas."
    }
  }
}

resource "mgc_network_security_groups_rules" "this" {
  # Mantém compatibilidade exata de chave para regras existentes no state:
  # "Egress-${r.egress}-ipv${r.ipv}-${r.port_min}-${r.port_max}-${replace(replace(r.cidr, ".", "-"), "/", "-")}"
  for_each = var.create ? {
    for index, r in var.rules : "Egress-${r.egress}-${"ipv${r.ipv}"}-${coalesce(r.port_min, 0)}-${coalesce(r.port_max, 0)}-${replace(replace(r.cidr, ".", "-"), "/", "-")}" => r
    if r.egress != null
  } : {}

  depends_on = [mgc_network_security_groups.this]

  description       = each.value.description
  security_group_id = mgc_network_security_groups.this[0].id

  direction        = each.value.egress == false ? "ingress" : "egress"
  ethertype        = "IPv${each.value.ipv}"
  remote_ip_prefix = each.value.cidr
  protocol         = each.value.protocol

  port_range_min = each.value.port_min != null ? tonumber(each.value.port_min) : null
  port_range_max = each.value.port_max != null ? tonumber(each.value.port_max) : null
}

# Associação de interfaces de rede usando o recurso oficial do provider
resource "mgc_network_security_groups_attach" "this" {
  for_each = var.create ? toset(var.interface_attachments) : []

  depends_on = [mgc_network_security_groups.this]

  security_group_id = mgc_network_security_groups.this[0].id
  interface_id      = each.value
}
