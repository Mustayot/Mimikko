# P5: enable or disable the Notes edge drawer

Source checkpoint for the original K95 binary state. The donor
[DevelopFragment.j/m](../../reference/source/def/DevelopFragment.java)
shows the currently selected state with Cancel, then case 10 writes
`settings_key_enable_left_drawer`. [DevelopAppLife.onCreate](../../reference/source/com/mimikko/mimikkoui/feature_launcher_settings/utils/DevelopAppLife.java#L29-L42)
reloads that private value; [ath](../../archived/decoded/smali_classes3/def/ath.smali)
initializes true and [ayi.bo](../../archived/decoded/smali_classes3/def/ayi.smali#L405-L454)
installs the edge manager only when enabled. That is static donor evidence,
not a new-device observation.

The maintained path will expose only this choice in the existing Desktop
tools footer, not reproduce unrelated developer settings or force a restart.
An explicit disabled value must survive Home return and cold reopen.
Cancel/Back and unchanged selections write nothing. Disabling must retire a
pending peek and any old release before it opens the Notes pane. Manual
Notes and Planner remain in their existing private routes with unchanged
security checks. No note data, new privilege, backup-scope expansion or
native Launcher3 patch is needed. Installed Android and paired official
2.7.6 comparison are not run.
