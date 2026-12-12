# Python CI supply-chain security standard

Version: 1.0

- Pin third-party GitHub Actions to full commit SHAs and annotate release versions.
- Pin uv to an exact tested version; never use latest or latest-known for reproducible CI.
- Set require-checksums: true. Before changing uv, confirm the pinned action bundles SHA-256 checksums for every intended runner target. If unavailable, update the action or supply an independently verified, platform-specific checksum; never silently disable verification.
- Commit uv.lock and use uv sync --locked and uv run --locked in new CI workflows. Check lockfile consistency. Preserve existing frozen-mode behavior during narrow maintenance and migrate separately.
- Preserve dependency-aware cache keys and trusted cache boundaries. Avoid unrelated changes to caching, runner images, Python or dependencies.
- Default workflow token permissions to contents: read; grant additional permissions per job as required. Prefer OIDC or short-lived credentials.
- Group routine Dependabot updates, prioritize security fixes, retain dependency and workflow security checks.
- Build releases from protected branches after successful validation. Consolidate maintenance changes and avoid redundant CI reruns and application releases for CI-only changes.
- Document temporary exceptions, risks, owners and removal conditions.

Example (retain each repository's tested uv version and cache policy):

```yaml
- name: Set up uv
  uses: astral-sh/setup-uv@1db35dd8eee11c5894872e0b383ae6c406cf738d # v10.4.0
  with:
    version: "0.11.19"
    require-checksums: true
    enable-cache: true
    cache-dependency-glob: uv.lock
```

This verifies the downloaded uv archive against the action-bundled or explicitly supplied digest. It does not replace dependency auditing or runner security.

References: [upstream implementation](https://github.com/astral-sh/setup-uv/pull/1139), [bundled checksums](https://github.com/astral-sh/setup-uv/blob/v10.4.0/src/download/checksum/known-checksums.json), [uv releases](https://github.com/astral-sh/uv/releases).
