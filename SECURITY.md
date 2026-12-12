# Security reporting and checks

Do not publish credentials, private datasets, or exploit details in public
issues or PRs. Private vulnerability reporting was **disabled** when checked
on 2026-10-31. Arrange a private channel with the maintainer before sending
sensitive details; no reporting email or response-time guarantee is advertised.

Once GitHub private reporting is enabled and verified, this document will link
to that channel. Do not interpret this pending setup as an invitation to post
sensitive reports publicly.

Run `make audit` to verify Robyn's JSON backend and check known advisories using
the locked dependency environment. The vulnerability audit requires network
access and uses pip-audit on Python 3.12/Linux, including all dependency groups.
No advisories are currently suppressed. Any future exception must record its
exact ID, reason, owner, and review date beside the audit configuration.

Robyn 0.88.0 declares `orjson` in its package metadata. The uv lock excludes
it, and `meteorjson[orjson]` provides the compatible import. Revisit this
substitution before Trail of Bits' maintenance window ends on May 31, 2027.

The CI workflow runs this audit for PRs, integration/release pushes, and weekly
after the workflow reaches the default branch. Dependency/service failures
fail the job; they are not clean audit results. Review Dependabot PRs manually.

Secret scanning and push protection were enabled when checked on 2026-10-31.
Dependabot security updates are declared in `infra/github/main.tf` and take
effect when that Terraform configuration is applied. CodeQL default setup
remains pending. Scans cannot guarantee that code or packages are safe. A
leaked credential needs rotation even if its file is later ignored.
