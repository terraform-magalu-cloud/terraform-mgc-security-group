# Security Group Examples

This directory contains reference implementations demonstrating how to use the **terraform-mgc-security-group** module.

## Available Examples

### 1. [Default Basic Example (examples/default)](./default/)
Demonstrates the minimal, recommended production setup for a standard web security group (HTTP/HTTPS ingress).

### 2. [Complete Advanced Example (examples/complete)](./complete/)
Demonstrates all features supported in Magalu Cloud provider `>= 0.56.0`:
- Disabling default egress rules (`disable_default_rules = true`)
- Associating network interfaces via `interface_attachments`
- Multi-protocol rules (`tcp`, `udp`, `icmp` without ports, and `all`)
- High port ranges (`port_min` to `port_max`)
- Ingress and custom egress configurations

---

### ⚠️ [Anti-Patterns / Incorrect Configurations (examples/invalid-antipatterns)](./invalid-antipatterns/)
A dedicated educational catalog illustrating **common mistakes and invalid configurations** (such as inverted port ranges, missing TCP ports, invalid CIDRs, duplicated rules, and exposed SSH). Each example includes an explanation of the failure and how to fix it properly.
