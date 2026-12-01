# Security policy

This is a reference implementation, not a hardened production system. Do not submit secrets, connection strings, customer configurations, session-host registration tokens, user information or internal network details in issues and PRs. Use GitHub's private security-advisory reporting channel where enabled. Never share sensitive files through public issues.

Before deployment, independently review RBAC, Azure Policy, Conditional Access, AVD host join, profile storage authentication, NSG rules, endpoint exposure, patching, image provenance, diagnostic logging, backup and disaster recovery. Infrastructure deployment and workloads may incur charges. Terraform state can contain sensitive values: use a secured, encrypted remote backend with access controls for real deployments.
