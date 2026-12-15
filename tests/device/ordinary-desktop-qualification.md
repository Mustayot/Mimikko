# One-run ordinary #173 desktop qualification prototype

Candidate-only feasibility; **Android NOT_RUN**. The app checkout is **exact**
`f60029548b15ab76d47528de6c29a502c13d4796`, tree
`8d23e629cad77e2de257cc43d2c9765aa36aee16`. Build that checkout and its
unchanged opt-in disposable fixture. Do not build this test branch, use a
worktree dirtied with harness files, or substitute the PR merge preview even
if its tree matches. The harness is a separate checkout descended from
`05fa6babc5f009dc243f2495540b7a10df3f22d2`.

## Present evidence and blockers

- #173 Quality run `49590780723` finished all four jobs, and the Actions
  artifacts endpoint returned no retained files. A build log or a package
  digest cannot replace APK bytes; there is no existing APK pair to reuse.
- The existing candidate-only workflow dispatch choices are
  `companion`, `first-run`, `both`, `companion-missing-renderer` and
  `all`. Its actual `all` branch runs only the first-run and two companion
  paths. It builds no opt-in device fixture and does not reach the new
  P3/P4 surfaces. Do not dispatch or retry it for this case.
- The existing API 28 runner already verifies a loopback-only host, boots
  one clean English LTR 1080×1920/420 dpi x86 guest, checks no guest
  forwarding defaults and radios off, and performs input as unprivileged
  Android shell after its documented offline setup. Reuse it unchanged for
  isolation. No change to existing isolation, installed-byte, route, Quality
  or paired Classic gates is required.
- Existing first-run automation intentionally selects **Do not set**.
  Desktop preflight intentionally requires the candidate resolved as Home,
  visible Home, and both installed APKs. A legitimate run must first
  complete guide and choose Home through normal on-screen controls (and
  optionally continue through the exposed offline exit), with only this
  disposable profile. Neither script can satisfy that requirement on the
  current hosted path; do not set the role through ADB, preload state or
  modify the guide. The currently available cloud Linux executor has no
  Android emulator, ADB, or KVM.

## Run once only after those requirements are met

Use the setup, ordinary Gradle builds and digest capture in
[ordinary candidate fixture replay](ordinary-candidate-replay.md). Use an
authorized isolated Linux emulator; this is not a request to use a personal
Windows device. Select Candidate Home visibly on the fresh guest, with
neither fixture leaf added and one ordinary Desktop 1 page with a vacancy.

For the API 28 consent boundary, continue through Welcome, Agreement,
occupation, birthday and name using throwaway values. On the guide's
**Set as your default Home?** page choose **Set** and press **Next**.
[HomeChoice](../../app/src/main/java/org/mimikko/launcher/HomeChoice.java)
uses public `Settings.ACTION_HOME_SETTINGS` for-result on API 28. In the
system's Home app settings select Mimikko Home (enter **Home app** first
if the system opens its Default apps list), then Back to the guide.
The settings return does not itself imply consent. Press the guide's
next explicit **Next** to recheck actual resolution; continue only once
the confirmation shows **Default Home: Yes**. Finish, use the ordinary
offline exit if the original assistant is unavailable, and establish
resolved and resumed Home with the existing desktop preflight. A cancel,
a missing Settings handler or a system dialog without the exact candidate
choice is a blocker, not permission to force a setting. These are
source-derived steps, not an observed Android setup.

Keep the built APK digests recorded before transport rather than taking
new expected values from the installed device.

```sh
python3 -B "$PLAN/tests/device/ordinary_desktop_replay.py" --checkout "$BUILD" \
  --commit f60029548b15ab76d47528de6c29a502c13d4796 \
  --tree 8d23e629cad77e2de257cc43d2c9765aa36aee16 \
  --apk "$APK" --apk-sha256 "$BUILT_APK_SHA256" \
  --fixture-apk "$FIXTURE" --fixture-sha256 "$BUILT_FIXTURE_SHA256" \
  --aapt2 "$ANDROID_HOME/build-tools/35.0.0/aapt2" --serial "$ANDROID_SERIAL"
```

The prototype checks independent source and artifact pins, then calls the
unchanged desktop preflight, which verifies installed candidate/fixture
bytes, the primary user, resolved and foreground Home, and the standard
local ADB transport in the isolated profile. P4 reuses the existing
folder cancel/Back/search, create/rename, Beta launch, same-process warm
return and observed cold cell/order checks. P3 starts only after P4 has
occupied Desktop 1. It selects a blank workspace sample outside owned
visible controls, opens Overview and taps the actual Edit-only Add action.
It requires the new Desktop 2 in complete ordinary navigation but no Add
action there. It leaves the new page empty/non-default, launches the
fixture Target, stops only the launcher background process via the existing
ordinary app-background operation, confirms exit and a new PID on Home,
then requires that the observed Desktop 2 has pruned. Missing selectors,
an unqualified baseline, boot/setup, external foreground and failed
identity proof are **BLOCKED**, not a pass.

P4 direct Add, cross-profile rows, retained populated page after restart,
P3 drag/default/reorder, P9 Mine and P7 K31 are separately **NOT_RUN** by
this script. P9 is a manual, same-profile extension on this same artifact
pair only after the basic replay. P7 K35 requires an API 31+ profile and a
real system wallpaper hint, not the API 28 runner. This does not qualify
work profiles, original companion assets/renderer or paired official
2.7.6. Keep reports separated by checkpoint and explicit PASS/FAIL/BLOCKED/
NOT_RUN. Never persist fixture screenshots, XML, raw ADB logs or APKs
into the repository.

## One hosted run proposal, not a workflow change

If no isolated operator-accessible Linux emulator exists, only a separately
reviewed authorized hosted qualification should be considered. Prefer one
dedicated branch-only `push` job with a single explicit allowed ref, no PR,
no secrets, `permissions: contents: read`, and checkout credentials disabled.
Do not change `main`, #173, the existing candidate workflow or default CI;
Quality push only targets `main`. The test checkout must be the reviewed
pinned harness HEAD; the separately pinned product checkout is the exact
commit/tree above. Use the repository's existing API 28 host/offline gates
and build the ordinary app APK plus the unchanged fixture APK once. A job
may run this prototype only after its normal guide/visible Home-choice step
has been demonstrated with accepted selectors and the existing preflight.
Until then a noninteractive hosted run cannot establish the Home
prerequisite, so do not queue it.

A repository workflow writer would need to approve any new job. If instead
using manual dispatch of an existing workflow, that workflow must exist on
the default branch with dispatch support and the requesting actor must have
[Actions write authorization](https://docs.github.com/en/rest/actions/workflows#create-a-workflow-dispatch-event);
the dispatch must target the exact approved ref. The available connector
does not expose dispatch. No workflow file, credential or run was changed.

Host-only:
`python3 -B -m unittest discover -s tests/device -p 'test_ordinary_desktop_replay.py'`.
This exercises synthetic ordinal completeness/leakage, blank bounds,
boundary and prerequisite failures, and add-before-prune state ordering;
it is not Android evidence.

