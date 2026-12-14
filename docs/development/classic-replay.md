# Classic replay

The [quality workflow](../../.github/workflows/quality.yml) tests two independent properties. Repository integrity checks the frozen APK identities, selected L1 resources, the zh-CN guide name and first-use preset groups. Classic replay measures a short sequence on three separate emulator installations. Neither job establishes full product acceptance.

## Automated comparison

The [plan](../../tests/parity/classic.json) starts with the explicit MAIN/LAUNCHER icon intent (M46), Back, the same entry again and a force-stop followed by re-entry. These are four checkpoints, not an assertion that M143 or M144 was reached. The plan also supports integer pixel coordinates for `["tap", x, y]` and `["swipe", x1, y1, x2, y2, duration_ms]`. Append steps only after confirming safe destinations on all tracks. Never script consent, accounts, purchases or access to a personal installation.

[Provisioning](../../tests/parity/replay.sh) requests the Android SDK license for the specific API 28 AOSP x86 image. Use the GitHub-hosted ephemeral runner for this authorized project only. [Each pass](../../tests/parity/offline.sh) creates a fresh AVD with no saved snapshot, starts the emulator and adb in a Linux network namespace with only loopback, disables guest Wi-Fi and mobile data, and installs one APK. This first automated profile uses the observed en-US system locale. Repeat zh-CN separately. Never forward ports, upload APKs or retain logs, XML, difference masks or screenshots as artifacts. The isolated ADB server is started explicitly before boot polling. Each boot probe is bounded and the entire boot phase has a four-minute deadline; guest setup and shutdown also have bounded waits. A stalled transport or incomplete cleanup blocks the pass rather than changing the reference or skipping checkpoints. Lifecycle diagnostics contain fixed categories and counts only.

The replay verifies the original emulator serial and expected guest UID across adb privilege changes. It reconnects only to the same emulator on a transient closed or offline transport, reissuing the transition at most once. Before unroot and again before installation, require airplane mode, both guest radios off and no forwarding IPv4 or IPv6 default route. Each address family's exact default-prefix query must succeed with no stderr and no stdout, except for one or more complete IPv6 kernel reject/null entries: loopback, kernel protocol, maximum metric, and ENETUNREACH (-101). The [kernel implementation](https://kernel.googlesource.com/pub/scm/linux/kernel/git/stable/linux-stable/+/8d09617b076fd03ee9ae124abce94dda17bf3723/net/ipv6/route.c) defines this non-forwarding entry. Hosted replay diagnosed a nonforwarding default. A [reported Android x86 routing dump](https://gist.github.com/mcr/4c1a46d05474a00f33a59c56946c4c92) and a [Linux kernel mailing-list report](https://lkml.iu.edu/1405.0/03549.html) show repeated null entries when enumerating all tables. Validate every complete line and account for every byte; any other route, warning, empty line, malformed record or query failure blocks the pass. Hosted confirmation of this diagnosis remains required. Raw query output stays private; fixed categories identify failures. The [synthetic controls](../../tests/ci/test_classic_adbd.py) exercise repeated null entries, complete byte accounting, and rejection of mixed, ambiguous or forwarding results. This does not change the reference, sampling or comparison policy.

The reference is always the SHA-256 pinned official 2.7.6. The other APKs come from the first parent of the tested merge and the tested merge itself. On a main push these are the previous and current trees. The [driver](../../tools/verification/classic_parity.py) verifies installed bytes and compares profile and plan digests. Each action settles for 1.5 seconds before UIAutomator and screencap sampling. This is a checkpoint test. It cannot measure intermediate animation, speech, touch latency, real-time lip sync or unscripted journeys.

- A checkpoint includes full RGB pixels and a separate ordered UI projection. The projection maps each tested package to the same role and retains external package names, widget classes, bounds, text, descriptions, focus, enablement, selection and other interaction flags. Resource IDs and implementation package names need not coincide.
- A newly lost match against L1 fails the job. Existing mismatches remain visible as DIFFERENT. For app-owned frames the check also protects every previously identical 64-pixel square between y=64 and the bottom 128 pixels. Full-frame checks still include the system bars. A missing or altered previously matching labeled or clickable app control also fails, even when the screen as a whole already differs. If the UI already differs, a third UI result blocks the PR. Changes inside the app area must preserve every existing exact pixel and gain exact matches against L1. An unresolved external reference window cannot authorize new app pixels. A rejected change needs investigation and a reviewed protocol decision if justified. Successful execution with outstanding differences cannot qualify that screen.
- Unknown profiles, missing evidence, bad commands, changed inputs, inconsistent traces or incomplete replay block the check. A system dialog describes only that dialog. Keep the underlying state BLOCKED. No exception is inferred from an unavailable service or a green run.
- The optional fixed reference starts as `null`. CI always samples fresh L1. A separate fixed record must come from repeated, reviewed L1 captures of this exact protocol. Never substitute a candidate capture. The base check rejects step removal and replacement of a pinned record. Review changes to the workflow, scripts and tests together.

## Private reproduction

Use Python 3.10+, platform-tools on PATH and `python -m pip install --only-binary=:all: Pillow==12.3.0` for PNG decoding and pixel operations. Run the [host controls](../../tests/ci/test_classic_parity.py) with `python -B -m unittest discover -s tests/ci -p test_classic_parity.py -v`. No device is contacted by these tests.

For exploratory checks follow the [isolation procedure](build-and-test.md#isolated-reference-passes) first. Use the same clean API 28 x86 snapshot at 1080 by 1920, 420 dpi, a known fallback Home and no personal data. Confirm host isolation and install exactly one verified APK per pass. Supply a fresh private directory outside the checkout. Replace the illustrative serial with the disposable emulator selector.

```bash
python tools/verification/classic_parity.py capture l1 --serial emulator-5554 --isolated --out "$PRIVATE/official"
# Restore the clean snapshot and install only the candidate before continuing.
python tools/verification/classic_parity.py capture candidate --serial emulator-5554 --isolated --apk app/build/outputs/apk/debug/app-debug.apk --out "$PRIVATE/candidate"
python tools/verification/classic_parity.py compare "$PRIVATE/official" "$PRIVATE/candidate" --out "$PRIVATE/diff"
```

The pairwise command rechecks the evidence and fails on **any** difference. Each white mask pixel marks a changed RGB value. A black mask cannot clear a UI mismatch. The three-track gate additionally needs a fresh `base` capture under the same private root. Use `python tools/verification/classic_parity.py gate "$PRIVATE"`. Exit 1 reports a difference under the selected policy and 2 reports blocked or invalid input. Capture alone supplies evidence only.

## Enforcement and review

Require pull requests targeting main to be current and require Repository integrity, Standalone Home and Classic replay from GitHub Actions. Check the live ruleset independently of the workflow file. Preserve the [exception register](../research/classic-reference.md#exception-register) and obtain an explicit scoped decision for any proposed departure. Keep raw evidence private and record only sanitized checkpoint results and outstanding gaps in the PR.

## Sources

- [Reference inventory](../research/classic-reference.md), [product acceptance](../product/vision.md#acceptance) and [runtime evidence](build-and-test.md#product-runtime-evidence).
- [Sensitive data policy](sensitive-data-policy.md), [replay implementation](../../tools/verification/classic_parity.py) and [workflow](../../.github/workflows/quality.yml).
