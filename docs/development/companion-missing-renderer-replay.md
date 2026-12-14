# Missing renderer replay

This case supports the missing-renderer acceptance check in
[issue #10](https://github.com/Mustayot/Mimikko/issues/10). It exercises the
development bird and its debug omission switch, never original character
material or real-user state. It does not simulate a particular vendor runtime
failure, test network transitions, or establish original 2.7.6 behavior.

## Adapter contract

The existing isolated candidate harness owns setup. Pass its verified
`FixtureAVD` to `companion_missing_renderer.run(device)` with the standard
companion profile, app data clean and the synthetic debug candidate already
installed and digest-verified. The guest must remain offline in the existing
loopback-only namespace. The case enters via the app icon. It must not run
against a user's Android device, on the official APK, or against state retained
from another case.

Success returns normally and emits fixed, candidate-only checkpoint lines.
A blocked run raises `ValueError` with a fixed checkpoint name from this case
or the reused setup journey. No XML, screenshots, raw device errors, package
inventory, paths or device identifiers are published. The caller retains
responsibility for bounded result reporting and cleaning only its disposable
candidate guest before a subsequent case.

Choose `companion-missing-renderer` in the existing [candidate fixture workflow](../../.github/workflows/companion-fixture.yml) to run this case alone. `all` (the fixture pull-request mode) runs companion, first-run, and missing-renderer in order on one build and one AVD. Each new case requires a clean verified synthetic reset; environment or provenance failures block later cases. Every case reports its own outcome, and any required case failure makes the job fail. Manual `companion` remains the default and `both` still selects only companion and first-run. No L1 replay or acceptance threshold changes.

## Observations

1. Reuse the companion appearance journey to verify plum, switch to teal in
   the real service page, return, and verify that teal survives a cold icon
   launch. This establishes a nondefault saved appearance.
2. Reopen the service page, expand the fixture controls, check the debug
   omission switch, and return to Home using the ordinary return control.
3. Require the enabled candidate Workspace, no Finch accessibility node, and
   both synthetic plum and teal pixel counts below the fixture's visibility
   threshold in the center of the prior on-screen figure bounds.
4. From that Home state, use the ordinary service-page swipe and reach the
   still-checked omission switch on the existing expanded page. Uncheck it
   without changing the color, then return and require rendered teal again.

The scoped host tests exercise the adapter with synthetic nodes and frames,
including lingering color or figure evidence, foreign Workspace ownership,
failed navigation, a wrong restored color and raw diagnostic suppression.
This is host evidence only. Android, physical-device, connectivity-loss and
original-runtime acceptance are **NOT_RUN**.

## Sources

- [Missing-renderer case adapter](../../tools/verification/companion_missing_renderer.py)
- [Host case controls](../../tests/ci/test_companion_missing_renderer.py)
- [Existing candidate fixture replay](companion-fixture-replay.md)
- [Home companion binding](../../app/src/main/java/org/mimikko/launcher/companion/HomeCompanion.java)
