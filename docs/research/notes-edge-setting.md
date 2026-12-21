# P5: enable or disable the Notes edge drawer

**Provisional source-backed restoration for the original K95 binary state.** The donor
[DevelopFragment.j/m](../../reference/source/def/DevelopFragment.java)
shows the currently selected state with Cancel, then case 10 writes
`settings_key_enable_left_drawer`. [DevelopAppLife.onCreate](../../reference/source/com/mimikko/mimikkoui/feature_launcher_settings/utils/DevelopAppLife.java#L29-L42)
reloads that private value; [ath](../../archived/decoded/smali_classes3/def/ath.smali)
initializes true and [ayi.bo](../../archived/decoded/smali_classes3/def/ayi.smali#L405-L454)
installs the edge manager only when enabled. That is static donor evidence,
not a new-device observation.

The maintained **Desktop tools → Notes edge gesture** row exposes only
this choice in the existing single-choice panel. It does not reproduce
unrelated developer settings or force a restart. The original default On
applies only when no value exists; a saved Off survives a reopen and an
unexpected value type prevents edge opening. Back, Cancel and choosing the
already selected value do not write. The attached Home controller revokes a
pending peek or release on disable, and enabling requires a new touch.
Manual Notes and Planner keep the existing protected routes. No note data,
permissions, backup-scope expansion or native Launcher3 patch is involved.

The [layout and gesture host probe](../../tests/ci/test_layout_choices.py)
uses the real chooser, preference adapter, touch, peek and release methods
with synthetic Android view/preference storage. The predecessor opened the
drawer on saved Off; the candidate exercises explicit Off, in-flight
revocation even across re-enable, RTL, stale choices, and reopened state.
It observes calls into the existing secured sink without reading a note.
Installed Android touch, persistence, and paired official 2.7.6 were not run.
