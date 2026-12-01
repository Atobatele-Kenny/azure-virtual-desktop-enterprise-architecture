# Risk register — initial release

| Risk | Consequence | Mitigation | Status |
|---|---|---|---|
| Image SKU or extension evolves | Host enrolment fails | Validate with current Microsoft docs and a live pilot | Open |
| Identity and app group assignments incomplete | No interactive user session | Review tenant prerequisites and test access group | Open |
| Unrestricted egress in example | Inadequate production hardening | Add controlled DNS, firewall and required FQDN policy | Open |
| Terraform state stores sensitive values | Credential exposure | Encrypted remote backend, restricted RBAC and ephemeral registration tokens | Open |
| No FSLogix profile design in base example | User settings not persisted by profile storage | Decide Azure Files/NetApp with supported auth | Open |
| No autoscale / DR | Cost or availability exposure | Capacity tests, scaling plan, failure injection | Open |
| Resources left running | Unexpected expenditure | Cost alerts, tagging and destroy checklist | Open |
