# Security Controls and Incident Response

Use this checklist for every new project, significant change, deployment and security-relevant dependency or integration. It is a repeatable baseline, not a guarantee of perfect security. Record evidence and residual risk; do not mark a control complete based only on intention.

## Required pre-change and pre-release checks

- [ ] Identify assets, trust boundaries, external providers, sensitive data and likely abuse cases.
- [ ] Confirm authentication, server-side authorization, least privilege and administrative access.
- [ ] Keep API keys, tokens, passwords, private keys, webhook secrets and environment values out of source code, commits, images, logs, screenshots and issue text.
- [ ] Use an approved secrets manager or platform secret store; provide only placeholders in `.env.example`.
- [ ] Give each environment and integration distinct credentials with the smallest practical scope.
- [ ] Prefer short-lived or dynamically issued credentials where supported; document owner, purpose, expiry and rotation procedure.
- [ ] Enable repository secret scanning and push protection where available; add CI secret scanning and dependency scanning.
- [ ] Review dependencies, lockfiles, build actions, plugins, third-party scripts and supply-chain permissions.
- [ ] Redact secrets and personal data from logs, errors, telemetry, artifacts and support exports.
- [ ] Verify TLS, secure cookies, CSRF protections where applicable, input validation, rate limits and safe file handling.
- [ ] Test failure, revocation, rotation, rollback and degraded-provider behavior.
- [ ] Record commands, results, skipped checks, evidence links and residual risks in the implementation record.

## Credential exposure response

Treat a suspected exposure as an active incident until evidence supports closure. Do not wait for proof of misuse before containment.

1. **Notify and preserve evidence.** Tell the owner and responsible security/provider contacts. Record discovery time, source, affected credential type, repository/branch/commit or artifact, systems involved, suspected exposure window and relevant logs. Never copy the secret into tickets or chat.
2. **Contain.** Revoke or disable the exposed credential immediately. Pause affected jobs, integrations or deployments if needed. Preserve relevant audit logs.
3. **Rotate.** Create a new least-privilege credential through the approved provider workflow. Update every consumer, environment, webhook, plugin, deployment and local development configuration that used the old value.
4. **Remove and scan.** Remove the secret from the working tree, generated artifacts, images and logs. Scan current files, Git history, branches, tags, caches, CI artifacts and deployment configuration. Revocation is still required even if history is rewritten.
5. **Investigate.** Review provider, repository, CI/CD, hosting, application and network logs for use of the exposed credential. Check unusual user agents, source locations, timing, permission changes, repository access, data access and outbound activity.
6. **Assess impact.** Identify affected systems, data, users, integrations and downstream credentials. Determine whether notification, legal, contractual or regulatory procedures apply. Do not claim “no impact” without evidence.
7. **Recover and verify.** Confirm the old credential is unusable, the replacement works with least privilege, monitoring is active, and all consumers no longer depend on the old value. Run relevant tests and a deployment smoke test.
8. **Close and learn.** Record timeline, root cause, containment, rotation, evidence, decisions, limitations, owner approval and prevention actions. Flag meaningful arguments, corrections or trade-offs as a case-study candidate.

## Evidence record

- Date / project / environment:
- Control scope and threat considered:
- Credentials or sensitive assets involved (never include secret values):
- Checks run and results:
- Evidence locations:
- Findings and severity:
- Remediation and verification:
- Residual risk and owner acceptance:
- Case-study candidate flag: Yes / No
- Next review or rotation date:

## References

- [OWASP Secrets Management Cheat Sheet](https://cheatsheetseries.owasp.org/cheatsheets/Secrets_Management_Cheat_Sheet.html)
- [OWASP CI/CD Security Cheat Sheet](https://cheatsheetseries.owasp.org/cheatsheets/CI_CD_Security_Cheat_Sheet.html)
- [GitHub secret scanning and push protection](https://docs.github.com/en/code-security/how-tos/secure-your-secrets/work-with-leak-prevention/push-protection-in-the-github-ui)
