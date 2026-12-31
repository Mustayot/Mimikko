# Classic replay

The [quality workflow](../../.github/workflows/quality.yml) tests two independent properties. Repository integrity checks the frozen APK identities, selected L1 resources, the zh-CN guide name and first-use preset groups. Classic replay measures a short sequence on three separate emulator installations. Neither job establishes full product acceptance.

## Automated comparison

The [plan](../../tests/parity/classic.json) starts with the explicit MAIN/LAUNCHER icon intent (M46), Back, the same entry again and a force-stop followed by re-entry. These are four checkpoints, not an assertion that M143 or M144 was reached. The plan also supports integer pixel coordinates for `["tap", x, y]` and `["swipe", x1, y1, x2, y2, duration_ms]`. Append steps only after confirming safe destinations on all tracks. Never script consent, accounts, purchases or access to a personal installation.

[Provisioning](../../tests/parity/replay.sh) requests the Android SDK license for the specific API 28 AOSP x86 image. Use the GitHub-hosted ephemeral runner for this authorized project only. [Each pass](../../tests/parity/offline.sh) creates a fresh AVD with no saved snapshot, starts the emulator and adb in a Linux network namespace with only loopback, disables guest Wi-Fi and mobile data, and installs one APK. This first automated profile uses the observed en-US system locale. Repeat zh-CN separately. Never forward ports, upload APKs or retain logs, XML, difference masks or screenshots as artifacts. The isolated ADB server is started explicitly before boot polling. Each boot probe is bounded and the entire boot phase has a four-minute deadline; guest setup and shutdown also have bounded waits. A stalled transport or incomplete cleanup blocks the pass rather than changing the reference or skipping checkpoints. Lifecycle diagnostics contain fixed categories and counts only.

The hosted compare step uses the same [Maven Central route as Standalone Home](build-and-test.md#ci-and-evidence) for both Gradle assemblies. Set `MIMIKKO_USE_MAVEN_CENTRAL_MIRROR=true` to reproduce that route. The opt-in selects a single existing mirror for Central, not a retry. Strict dependency verification, Google Maven, compiler pins, isolated captures and comparison rules are unchanged.

The replay verifies the original emulator serial and expected guest UID across adb privilege changes. It reconnects only to the same emulator on a transient closed or offline transport, reissuing the transition at most once. Before unroot and again before installation, require airplane mode, both guest radios off and no forwarding IPv4 or IPv6 default route. Each address family's exact default-prefix query must succeed with no stderr and no stdout, except for one or more complete IPv6 kernel reject/null entries: loopback, kernel protocol, maximum metric, and ENETUNREACH (-101). The [kernel implementation](https://kernel.googlesource.com/pub/scm/linux/kernel/git/stable/linux-stable/+/8d09617b076fd03ee9ae124abce94dda17bf3723/net/ipv6/route.c) defines this non-forwarding entry. Hosted replay diagnosed a nonforwarding default. A [reported Android x86 routing dump](https://gist.github.com/mcr/4c1a46d05474a00f33a59c56946c4c92) and a [Linux kernel mailing-list report](https://lkml.iu.edu/1405.0/03549.html) show repeated null entries when enumerating all tables. Validate every complete line and account for every byte; any other route, warning, empty line, malformed record or query failure blocks the pass. Hosted confirmation of this diagnosis remains required. Raw query output stays private; fixed categories identify failures. The [synthetic controls](../../tests/ci/test_classic_adbd.py) exercise repeated null entries, complete byte accounting, and rejection of mixed, ambiguous or forwarding results. This does not change the reference, sampling or comparison policy.

The reference is always the SHA-256 pinned official 2.7.6. The other APKs come from the first parent of the tested merge and the tested merge itself. On a main push these are the previous and current trees. The [driver](../../tools/verification/classic_parity.py) verifies installed bytes and compares profile and plan digests. Each action settles for 1.5 seconds before UIAutomator and screencap sampling. This is a checkpoint test. It cannot measure intermediate animation, speech, touch latency, real-time lip sync or unscripted journeys.

- A checkpoint includes full RGB pixels and a separate ordered UI projection. The projection maps each tested package to the same role and retains external package names, widget classes, bounds, text, descriptions, focus, enablement, selection and other interaction flags. Resource IDs and implementation package names need not coincide.
- A newly lost match against L1 fails the job. Existing mismatches remain visible as DIFFERENT. For app-owned frames the check also protects every previously identical 64-pixel square between y=64 and the bottom 128 pixels. Full-frame checks still include the system bars. A missing or altered previously matching labeled or clickable app control also fails, even when the screen as a whole already differs. If the UI already differs, a third UI result blocks the PR. Changes inside the app area must preserve every existing exact pixel and gain exact matches against L1. An unresolved external reference window cannot authorize new app pixels. A rejected change needs investigation and a reviewed protocol decision if justified. Successful execution with outstanding differences cannot qualify that screen.
- Unknown profiles, missing evidence, bad commands, changed inputs, inconsistent traces or incomplete replay block the check. A system dialog describes only that dialog. Keep the underlying state BLOCKED. No exception is inferred from an unavailable service or a green run.
- An official cold checkpoint with an app-owned hierarchy but no observable controls is always blocked. Only after that rejection does the driver make one separate observation, without relaunching, waiting or changing the original files. A fixed category distinguishes controls appearing later, a second empty window, a changed foreground or an unavailable observation. The temporary observation is discarded. This cannot prove what was visible at the original instant or turn a failed checkpoint into a pass.
- The optional fixed reference starts as `null`. CI always samples fresh L1. A separate fixed record must come from repeated, reviewed L1 captures of this exact protocol. Never substitute a candidate capture. The base check rejects step removal and replacement of a pinned record. Review changes to the workflow, scripts and tests together.

### Advisory stage labels

Each existing checkpoint emits three fixed labels after the private image and hierarchy pass the existing record checks. No action, delay, extra observation, artifact, input, role transition or permission is added. The labels do not enter the projection, pinned record, comparison or pass/fail result. They are hints from the same private hierarchy, not a new fingerprint of its resource IDs or proof of consent, readiness, Home role, or visual fidelity.

- **Official:** [b0](../../archived/decoded/res/layout/b0.xml) defines the guide pager; its descendant [ez](../../archived/decoded/res/layout/ez.xml) logo can identify Welcome. [az](../../archived/decoded/res/layout-v21/az.xml) defines the separate preparation pager and indicator/action band. The [pinned L1/L3 resource comparison](../research/classic-reference.md#first-run-resource-comparison) verifies the typed layouts. Use only the corresponding frozen resource names and class combinations if the official snapshot actually emits them. `GUIDE` alone does not identify a form or prove successful navigation.
- **Maintained builds:** the ordinary Welcome title and shared offline exit [stable IDs](../../app/src/main/res/values/first_run_ids.xml) mark already-existing controls in [FirstRun](../../app/src/main/java/org/mimikko/launcher/FirstRun.java). The same exit plus a [preparation footer marker](../../app/src/main/res/layout/preparation_panel.xml) names preparation without inferring its outcome. Setup requires the three scoped [setup controls](../../app/src/main/res/layout/home_setup.xml); Workspace requires the maintained launcher root and its own workspace descendant. Other guide forms and unqualified official Workspace remain unrecognized.
- **Uncertain evidence:** missing, partial, duplicate, foreign-path, invalid-bounds, unsupported or conflicting markers do not promote an app-owned sample beyond `UNKNOWN`. `EXTERNAL` means the already-validated top window belonged to another package, not that the underlying app was visible. No text, user-provided labels, descriptions, package names from samples, screenshots or raw XML enter the stage log.

The [synthetic host controls](../../tests/ci/test_classic_parity.py) exercise those cases, equal record bytes when only IDs differ, and the same four isolated actions. They are not installed observations. Runs made before the report expose app ownership and mismatch counts only; those aggregates cannot assign stages retroactively.

### Optional pre-consent Agreement reader

For a deliberate `Repository quality` manual dispatch, enable **paired_reader** to add
one bounded journey on the already isolated official and candidate tracks after their
unchanged four standard checkpoints. Default PR/push jobs do not run this extension.
Both tracks must show their unique, enabled Welcome Next in their own input window;
the exact GuideActivity (official) or Launcher-owned dialog (candidate) window
identity must remain stable before and after each capture, after inspection and
immediately before input. Then one upward swipe is issued strictly inside the
identified offline HTML reader, rejecting potentially interactive unrelated nodes
intersecting the swipe line.
System Back must lead to Welcome before the sole reopening tap. It never taps either
Agreement action, advances to Career, accepts a policy, or uploads device evidence.
If the WebView is unavailable or controls/scroll are ambiguous, the probe reports
BLOCKED, stops further input on that track, and retains only its independently
qualified prefix if its original emulator profile remains verifiable. The other
isolated track still runs once. The comparison checks only corresponding qualified
checkpoints, reports fixed marker counts on missing/ambiguous reader controls,
and exits 2 for incomplete pairs even when the prefix matches. Complete pairs report
stage-by-stage pixels, projected UI, inner-document matches and whether the scrolled
viewport survived Back and reopening. A green
four-checkpoint gate alone does not qualify the extension. Exact disagreement on a
manual pair fails the extended comparison, not necessarily the product. Pin the run,
inspect the failing evidence category, and reproduce before changing production code.

The initial opt-in [run 53018658726](https://github.com/Mustayot/Mimikko/actions/runs/53018658726/job/164166117058)
(exact `ea0f5d7d`) observed L1 Welcome at 18:41:58 UTC and opening the
Agreement at 18:42:03 UTC on December 31, 2026. The post-swipe observation
blocked at 18:42:13 UTC on the unique-reader/navigation-marker check; the
candidate had not run. There is no raw hierarchy artifact, so neither the
specific missing or duplicate marker nor unexpected navigation is established.
L1's frozen `er.xml` places its WebView and fixed action row in separate
containers, and the AgreementFragment exposes explicit button navigation.
That source does not justify weakening the post-swipe marker requirement.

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
