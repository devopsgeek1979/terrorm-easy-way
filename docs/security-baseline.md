# Security Baseline

## Identity And Access

- Use a dedicated least-privilege vSphere service account for Terraform
- Limit the account to the target datacenter, cluster, datastore, and folder scope
- Prefer SSO-backed identities and strong MFA for human operators

## Secrets Management

- Do not commit `terraform.tfvars` or secret-bearing `.auto.tfvars` files to source control
- Store `vsphere_password` in a secure secret store or pass it through your CI or shell environment
- Rotate vSphere credentials on a defined cadence

## Terraform State Protection

- Store remote state in a protected backend when collaborating across a team
- Encrypt state at rest and in transit
- Restrict access because state may contain sensitive infrastructure metadata

## Template And ISO Hygiene

- Use hardened templates for standard template-based builds
- Validate checksums for OVA and ISO artifacts before use
- Keep unattended answer-file ISOs free of reusable plaintext secrets when possible

## Network Security

- Restrict vCenter API access to trusted operator networks
- Place provisioned workloads on the correct segmented portgroups
- Review firewall rules required for OS validation after build completion

## Audit And Monitoring

- Log Terraform runs in CI or a shared execution system where possible
- Keep vCenter task history enabled for change tracking
- Monitor provisioning failures, datastore usage, and guest heartbeat health
