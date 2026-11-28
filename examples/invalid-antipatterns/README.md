# ⚠️ Exemplos de Configurações Incorretas (Anti-patterns)

> [!CAUTION]
> **ESTE DIRETÓRIO CONTÉM EXEMPLOS INTENCIONALMENTE INCORRETOS.**
> Os códigos contidos aqui demonstram erros de validação sintática, lógica e vulnerabilidades graves de segurança para fins educativos e de referência para os desenvolvedores. **NÃO use esses blocos em produção.**

---

## 🚫 Catálogo de Erros e Como Evitá-los

| # | Problema | Exemplo Incorreto | Como Fazer Corretamente |
|---|---|---|---|
| **1** | **Nome curto (< 5 caracteres)** | `name = "sg1"` | `name = "sg-web-production"` (mínimo de 5 caracteres) |
| **2** | **TCP/UDP sem portas** | `protocol = "tcp"` sem `port_min` / `port_max` | Sempre defina `port_min = 80` e `port_max = 80` para TCP e UDP. |
| **3** | **Portas invertidas** | `port_min = 443`, `port_max = 80` | `port_min = 80`, `port_max = 443` (`port_min <= port_max`) |
| **4** | **Porta fora do range** | `port_min = 70000` | As portas devem estar entre `0` e `65535`. |
| **5** | **Versão de IP inválida** | `ipv = 5` | Use `ipv = 4` (padrão) ou `ipv = 6`. |
| **6** | **CIDR malformado** | `cidr = "999.999.999.999/99"` | Use notação CIDR válida (ex: `10.0.0.0/16`, `0.0.0.0/0`). |
| **7** | **Protocolo não suportado** | `protocol = "ftp"` | Use apenas `tcp`, `udp`, `icmp` ou `all`. |
| **8** | **Regras duplicadas** | Mesma regra repetida duas vezes | Remova a regra duplicada da lista `rules`. |
| **9** | **SSH aberto para o mundo** | `port_min = 22, cidr = "0.0.0.0/0"` | Restrinja a porta 22 para a VPN ou IP fixo corporativo (ex: `203.0.113.10/32`). |

---

### Testando essas falhas
Todas essas falhas de validação são testadas automaticamente em:
- [tests/rules_validation.tftest.hcl](../../tests/rules_validation.tftest.hcl)
