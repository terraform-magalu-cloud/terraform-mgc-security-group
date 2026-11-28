# ❌ ANTI-PATTERN / PROVISIONAMENTO INCORRETO ❌
# ==============================================================================
# ATENÇÃO: ESTE ARQUIVO DEMONSTRA PRÁTICAS E CONFIGURAÇÕES INCORRETAS
# QUE CAUSAM FALHAS DE VALIDAÇÃO, ERROS EM TEMPO DE EXECUÇÃO OU VULNERABILIDADES.
# NÃO UTILIZE ESSES BLOCOS EM AMBIENTES DE PRODUÇÃO!
# ==============================================================================

# ------------------------------------------------------------------------------
# ERRO 1: Nome do Security Group curto demais (< 5 caracteres)
# Motivo da falha: A validação em variables.tf exige length(var.name) >= 5.
# ------------------------------------------------------------------------------
module "invalid_name_too_short" {
  source = "../../"

  # ❌ INCORRETO: Menos de 5 caracteres
  name = "sg1"
}

# ------------------------------------------------------------------------------
# ERRO 2: Omissão de portas obrigatórias para protocolo TCP ou UDP
# Motivo da falha: TCP e UDP exigem port_min e port_max válidos.
# Omitir portas em TCP/UDP gerará erro de validação.
# ------------------------------------------------------------------------------
module "invalid_tcp_missing_ports" {
  source = "../../"
  name   = "sg-invalid-tcp"

  rules = [
    {
      description = "TCP sem portas"
      # ❌ INCORRETO: Omitir port_min e port_max para protocolo TCP
      protocol    = "tcp"
      cidr        = "0.0.0.0/0"
    }
  ]
}

# ------------------------------------------------------------------------------
# ERRO 3: Intervalo de portas invertido (port_min > port_max)
# Motivo da falha: A validação rejeita intervalos onde o início é maior que o fim.
# ------------------------------------------------------------------------------
module "invalid_port_range_inverted" {
  source = "../../"
  name   = "sg-inverted-ports"

  rules = [
    {
      description = "Portas invertidas"
      protocol    = "tcp"
      # ❌ INCORRETO: Porta mínima maior que a máxima
      port_min    = 443
      port_max    = 80
      cidr        = "0.0.0.0/0"
    }
  ]
}

# ------------------------------------------------------------------------------
# ERRO 4: Portas fora do range TCP/IP (0 a 65535)
# Motivo da falha: Valores negativos ou superiores a 65535 são inválidos.
# ------------------------------------------------------------------------------
module "invalid_port_out_of_bounds" {
  source = "../../"
  name   = "sg-port-out-of-bounds"

  rules = [
    {
      description = "Porta inválida"
      protocol    = "tcp"
      # ❌ INCORRETO: Porta 70000 não existe no padrão TCP/IP
      port_min    = 70000
      port_max    = 70000
      cidr        = "0.0.0.0/0"
    }
  ]
}

# ------------------------------------------------------------------------------
# ERRO 5: Versão de IP não suportada (diferente de 4 e 6)
# Motivo da falha: Apenas IPv4 (4) e IPv6 (6) são válidos.
# ------------------------------------------------------------------------------
module "invalid_ip_version" {
  source = "../../"
  name   = "sg-invalid-ipv"

  rules = [
    {
      description = "Versão IP inválida"
      # ❌ INCORRETO: ipv deve ser 4 ou 6
      ipv         = 5
      protocol    = "tcp"
      port_min    = 80
      port_max    = 80
      cidr        = "0.0.0.0/0"
    }
  ]
}

# ------------------------------------------------------------------------------
# ERRO 6: Formato de CIDR malformado
# Motivo da falha: A máscara de sub-rede ou formato de IP é inválido.
# ------------------------------------------------------------------------------
module "invalid_cidr_format" {
  source = "../../"
  name   = "sg-invalid-cidr"

  rules = [
    {
      description = "CIDR malformado"
      protocol    = "tcp"
      port_min    = 80
      port_max    = 80
      # ❌ INCORRETO: 999.999... não é um IP nem CIDR válido
      cidr        = "999.999.999.999/99"
    }
  ]
}

# ------------------------------------------------------------------------------
# ERRO 7: Protocolo não permitido
# Motivo da falha: Apenas 'tcp', 'udp', 'icmp' e 'all' são aceitos.
# ------------------------------------------------------------------------------
module "invalid_protocol" {
  source = "../../"
  name   = "sg-invalid-protocol"

  rules = [
    {
      description = "Protocolo não suportado"
      # ❌ INCORRETO: Protocolos como 'ftp', 'sctp' etc. não são aceitos
      protocol    = "ftp"
      port_min    = 21
      port_max    = 21
      cidr        = "0.0.0.0/0"
    }
  ]
}

# ------------------------------------------------------------------------------
# ERRO 8: Regras duplicadas na mesma lista de regras
# Motivo da falha: O bloco terraform_data.validate_rules verifica duplicatas
# com precondition { condition = length(var.rules) == length(distinct(var.rules)) }.
# ------------------------------------------------------------------------------
module "invalid_duplicate_rules" {
  source = "../../"
  name   = "sg-duplicate-rules"

  rules = [
    # ❌ INCORRETO: Duas regras exatamente idênticas
    {
      description = "Regra duplicada 1"
      protocol    = "tcp"
      port_min    = 80
      port_max    = 80
      cidr        = "0.0.0.0/0"
    },
    {
      description = "Regra duplicada 1"
      protocol    = "tcp"
      port_min    = 80
      port_max    = 80
      cidr        = "0.0.0.0/0"
    }
  ]
}

# ------------------------------------------------------------------------------
# ERRO 9: Exposição de SSH (Porta 22) aberta para toda a internet pública
# Motivo: VULNERABILIDADE CRÍTICA DE SEGURANÇA (Anti-pattern de infraestrutura)
# ------------------------------------------------------------------------------
module "insecure_ssh_world_exposed" {
  source = "../../"
  name   = "sg-insecure-ssh"

  rules = [
    {
      description = "❌ VULNERABILIDADE: Porta 22 (SSH) aberta para toda a internet"
      protocol    = "tcp"
      port_min    = 22
      port_max    = 22
      # ❌ INCORRETO: Nunca exponha SSH para 0.0.0.0/0; restrinja à sua VPN/IP corporativo
      cidr        = "0.0.0.0/0"
    }
  ]
}
