# Sensitive data policy

## 1. Scope

Keep credentials, identifying information and raw operator evidence out of Git, including private branches, PRs and CI output. The [tracking decision](../decisions/0009-track-the-build-inputs-in-the-private-remote.md) covers specific preserved inputs only. Never copy vendor literals into authored files or use them as credentials.

## 2. What to keep out

| Material | Handling |
| --- | --- |
| Private keys, keystores, passwords, API tokens, cookies and session data | Supply secrets outside Git. No embedded defaults, command examples with values or captured transcripts |
| Device serials, raw model strings, personal paths, account names, contacts and installed apps | Use non-identifying categories, placeholders and synthetic fixtures |
| Logs, screenshots, UI dumps, notifications, personal conversations and optional AI memory | Keep raw evidence private. Share only necessary, sanitized observations |
| Publicly obtainable reference APKs, assets, libraries and generated trees | Not confidential merely because they are proprietary. Follow the [material policy](third-party-material.md) for lawful use, provenance and tracking; do not add redundant copies |

For compatibility evidence, a non-identifying hardware family, API level, ABI and display configuration are more useful than a device serial. A test report should describe the result without identifying the operator.

## 3. Local evidence

Keep excluded research material outside the working tree. Protect access, minimize retention of personal data and back up irreplaceable research securely. The [environment guide](environment-setup.md) §4 describes the optional archive. The archive is not a credential store and is not needed for a normal unsigned rebuild.

## 4. Redacting keys

Omit the value. Identify the role of the secret, not its contents. Historical research may show a truncated prefix under [ADR 0005](../decisions/0005-documentation-naming-and-evidence-standard.md); do not add prefixes of live credentials. Use a placeholder such as `<secret>` in examples. Keep diagnostic output and test failures free of values, including command arguments.

Do not assume a redacted console command proves process arguments or log files are safe. See [signing](build-guide.md#7-why-signing-is-a-separate-step).

## 5. Paths and placeholders

Use repository-relative paths. Replace external locations and identifiers with descriptive placeholders such as `<local-archive>`, `<workspace>`, `<user-dir>`, `<apk-dir>`, `<python>` and `<device>`. Do not link to private evidence.

## 6. Incident response

1. Stop publication. If a live credential may have been exposed, have its owner revoke or rotate it immediately. Use the [private reporting procedure](../../SECURITY.md#2-reporting-a-vulnerability-privately).
2. Identify affected paths, commits, logs and artifacts without repeating the value. Remove or redact the exposure in authored work. Preserve the integrity of frozen material; report unexpected findings there separately.
3. Recheck the outgoing content. A follow-up deletion does not erase history. Coordinate any history or artifact cleanup with the maintainer; do not rewrite shared history unilaterally.

## 7. Review before committing

- Check `git status --porcelain`, `git diff --cached --stat` and the actual staged diff. For remote-only work inspect the proposed files against the pinned parent and verify the resulting commit before advancing the branch.
- Check new content for private data, identifying metadata, secrets and extra vendor copies. Review the public-facing title and description as well as the files.
- Run `python tools/verification/repo-hygiene.py` in a checkout. In remote-only work report the focused checks actually run and verify full repository integrity on the PR before claiming it passed. Inspect findings privately, without posting matched text.
- [verified] The [scanner](../../tools/verification/repo-hygiene.py) distinguishes existing vendored material and tracked inputs from new findings. It scans working files and normally respects Git ignores. It is not a substitute for staged diff review. Do not exclude a new finding to make the gate pass.
- Confirm the destination is the intended public project remote. Apply material-use obligations to distributable artifacts separately from sensitive-data checks.

## Sources

- [Security policy](../../SECURITY.md), [documentation standard](documentation-style.md), [tracking decision](../decisions/0009-track-the-build-inputs-in-the-private-remote.md).
- [Hygiene scanner](../../tools/verification/repo-hygiene.py), lines 100–125, 153–207 and 325–366; [CI repository gate](../../tools/verification/ci.py), lines 156–171.
