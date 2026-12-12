# Security policy

## 1. Scope

This repository is a reverse-engineering research project built around a
discontinued Android launcher (`com.mimikko.mimikkoui`). It is not a service, it
has no server component, and it is not distributed as software to end users.

The following are in scope for a security report:

| Area | Example of an in-scope finding |
|---|---|
| Repository content | A committed keystore, private key, API token, password, device serial number or personal account name that should not be public |
| Documentation | Instructions that would expose a contributor's machine, device or account; an absolute personal path presented as a current instruction |
| Tooling under `tools/`, `tests/` | A script that writes secrets to disk, logs credentials, or sends data to a third party |
| The archived build recipe | A step that silently downloads an unverified binary, or a verification that can be bypassed |
| Provenance claims | A third-party component described as original work, or a licence claim that is wrong |

Out of scope:

- Vulnerabilities in the original vendor application. This project does not
  maintain that application and cannot patch it. Report those to its owner.
- Vulnerabilities in third-party libraries listed in `THIRD_PARTY_NOTICES.md`.
  Report them upstream; this repository only records what is embedded in a 2019
  build.
- Anything that requires attacking a device or account you do not own.

## 2. Reporting a vulnerability privately

Do not open a public issue for a security finding, and do not paste the secret
itself into any issue, chat or pull request.

Report it through the private channel of the code host this repository is hosted
on — the platform's own private vulnerability reporting / security advisory
feature, addressed to the repository maintainers. If that feature is unavailable,
contact the maintainer account that owns the repository directly through the
host's private messaging, and say only which class of problem you found and which
path it is in.

Include in the private report:

1. the path and line of the problem, or a description precise enough to find it;
2. the class of data exposed (key, token, keystore, device identifier, personal
   name, absolute path) and how long it has been present;
3. whether it is already reachable from the default branch history, not just the
   working tree — a secret in a commit needs history rewriting, not a follow-up
   commit that deletes the file.

There is deliberately no contact address in this file: a hardcoded address rots,
and an address in a public repository attracts automated spam. Use the host's
private channel.

Acknowledgement target is within seven days. There is no paid bounty programme
and no guaranteed fix window; this is an unmaintained research archive with a
small number of contributors.

## 3. How secrets are handled

The rules are normative and live in
`docs/development/sensitive-data-policy.md`. In summary:

- Secrets never enter Git: no private keys, keystores, signing passwords, API
  keys, tokens, cookies, session identifiers or account credentials.
- The one application-level key that is discussed in research material (the asset
  encryption key used by the product) is documented by its **algorithm, mode,
  IV, padding and derivation path** only. The literal is redacted to its first
  six characters followed by `…`, marked `(full key withheld)`.
- Device identifiers (ADB serial numbers, IMEI, Android ID, advertising ID, real
  device model strings) and personal account or directory names are never
  written to this repository. Evidence files that contain them stay in the local
  archive outside Git.
- Absolute paths appear only as historical evidence, and only in placeholder
  form: `<workspace>`, `<apk-dir>`, `<python>`, `<user-dir>`, `<device>`. Never as
  a current instruction.
- Tooling takes paths from CLI arguments or environment variables. No script in
  this repository hardcodes a drive letter or a user directory.

If you find a secret that has already been committed, treat it as disclosed:
rotate it first, then report it. Deleting the file in a later commit does not
remove it from history.

## 4. Known risks this project accepts, and will not hide

1. **A committed keystore or token is a leak, and it is the most likely mistake
   here.** This project builds and signs an APK. Signing needs a keystore and its
   passwords; the natural shortcut is to put them next to the build script. That
   would publish a signing identity: anyone could produce APKs that appear to
   come from this project, and any key reused elsewhere would be compromised too.
   `.gitignore` blocks `*.jks`, `*.keystore`, `*.p12`, `*.pfx`, `*.pk8`, `*.pem`,
   `*.key`, `.env*` and `secrets.*`, but ignore rules are not a guarantee. Treat
   the review checklist in `docs/development/sensitive-data-policy.md` as
   mandatory, and run `python tools/verification/repo-hygiene.py` before every
   commit.
2. **The tracked tree contains proprietary third-party material.** The decompiled
   application code and resources in `archived/decoded/` are the vendor's
   property. A private repository does not change that: Git hosting is
   redistribution to everyone with access, and the host's own terms apply. Do not
   publish this repository, do not make it public, and do not add a remote that
   uploads it to a service you do not control.
3. **Extracted evidence is more dangerous than it looks.** Logcat dumps, UI
   hierarchy dumps and screenshots from a real phone carry the ADB serial, the
   device model, installed-package lists, notification text and absolute paths.
   They are excluded from Git for that reason. Do not "temporarily" add one to
   illustrate a document.
4. **Native libraries are opaque.** The archived build references four vendor
   native libraries (see `THIRD_PARTY_NOTICES.md`). They cannot be reviewed here,
   they are not redistributed by this repository, and they should not be executed
   on a host you care about. Run the archived build on a disposable device or
   emulator.
5. **The application talks to third-party servers.** Tools that replay network
   traffic or probe endpoints must be pointed only at infrastructure you are
   authorised to test. Do not use this repository's tooling against the vendor's
   live services.

## 5. What this project will not do

- It will not redistribute proprietary binaries or copyrighted assets. APKs,
  jars, native libraries, keystores, Live2D models, textures, voice recordings and
  the first-party character bundle are excluded from the repository and supplied
  locally.
- It will not publish bypass, cracking, licence-circumvention or
  anti-tamper-defeat instructions. Research notes describe how the application is
  structured and how its own build can be reproduced; they do not provide a way
  to unlock paid content or to defeat another party's protection.
- It will not help attack a device, an account or a service. Requests for that
  are declined, not answered privately.
- It will not accept an unsupported licence claim, nor describe third-party
  material as original work.
- It will not add a git remote, push to a public host, or publish release
  artefacts from this repository.

## 6. Supported versions

Nothing here is a supported product. The only configuration that is expected to
work is the one described in
`docs/development/external-assets-and-dependencies.md`: the archived v19 tree
with the pinned toolchain (`apktool` 2.9.3, `uber-apk-signer` 1.3.0, JDK 17).
Other version combinations are unverified and no support is claimed for them.

## Sources

- `docs/development/sensitive-data-policy.md` (this repository: the normative rules)
- `.gitignore` (this repository: credential and asset exclusion patterns)
- `THIRD_PARTY_NOTICES.md` (this repository: what is third-party and what is excluded)
- `tools/build/provision-toolchain.ps1` (this repository: hash-pinned toolchain provisioning)
- `archived/decoded/apktool.yml` (archived build target: version, SDK levels)
