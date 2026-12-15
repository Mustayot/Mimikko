# P6 New shortcut editor: staged slot return

This recovery uses the L3 three-mode sequence in ShortcutMenuContainer:
normal tap launches, long press enters edit, tapping an editable slot or the
virtual Add tile enters the choice pool. The pool changes a provisional choice
on each tap; akP persists that final choice when the original Back/close path
returns to edit. ShortcutMenuAdapter's akK provides the edit-only Add tile
below its 16-span limit. The mode-2 gear opens the same M167 settings.

The maintained path uses its existing four-column editor and a native choice
dialog with an icon/name preview. Explicit Back or OK applies the final preview once. Legacy Back requires a
matching uncanceled key release. API 33+ uses a callback on the picker window
when platform predictive Back is enabled, with the existing key fallback when
it is not. Generic cancel, parent dismissal and outside touches cannot save. The pool
rechecks the ordered saved slots, exact component/profile and fresh
launchability before a write. The virtual Add tile cannot become a drag source,
drop target or persisted slot. Disabled/missing configured slots are not
silently replaced; the existing explicit release path remains. M167 changes
rebind the parent and a switch to Old closes the New editor on settings return.

Provisional differences: native picker rather than the original blurred panel,
existing move/remove accessibility actions, preserved intentional empty custom
order, and no unqualified two-span service entries or reproduced original
animations. This does not alter the existing P6 opening gesture, temporary
drag-preview ownership or the Old quick menu. Host draft and wiring tests are
not Android touch, Back, focus or paired 2.7.6 acceptance.
