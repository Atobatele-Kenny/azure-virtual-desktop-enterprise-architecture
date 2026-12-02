# Security considerations

I treat the AVD control plane, session hosts, identity configuration and application access as separate security responsibilities. The reference implementation is not a hardened production system, and the optional session-host baseline does not establish a validated identity or enrolment boundary.

Before deployment, I would review RBAC, Azure Policy, Conditional Access, host join, profile storage authentication, NSG rules, endpoint exposure, patching and image provenance. Diagnostic logging, backup and disaster recovery also need to be validated against the operational requirements.

Terraform state can contain sensitive values. For real deployments, I recommend an encrypted remote backend with restricted access. Infrastructure and workloads may incur charges.

## Reporting vulnerabilities

Use GitHub private security-advisory reporting where enabled. Do not include secrets, connection strings, customer configurations, registration tokens, user information or internal network details in public issues or pull requests.
