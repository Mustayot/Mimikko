# P8 built-in widget families

**Provisional source checkpoint; installed comparison not run.** Scope: the ordinary
Widgets catalogue from Home Overview and the equivalent Bottom panel route.
Paired official 2.7.6 and installed Android are NOT_RUN.

## Frozen donor

- [Group list](../../archived/decoded/res/xml/v.xml) lists two local Weather
  families before conditional Station Board and Assistant voice families. In
  group one the 1 × 3 Previous variant precedes the 4 × 1 Launcher variant.
  In group two the 2 × 3 BottleIn precedes the 1 × 3 BottleOut.
- [Widget metadata](../../archived/decoded/res/xml/r.xml) supplies these spans
  and individual preview bindings. [The native donor adapter](../../reference/source/com/android/launcher3/widget/h.java)
  prepends its custom groups ahead of the normal alphabetized package rows,
  and uses their supplied member order rather than sorting them by cell size
  or label. [The donor provider](../../reference/source/com/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/c.java)
  omits empty or gated groups.

## Maintained scope

Present the four already available local providers as those two separate
groups, while keeping platform provider metadata, exact components, previews,
current-profile filtering, Back and the existing drag/accessibility placement
and owned configuration pipeline. Keep normal package rows and ordering,
including unrelated widgets/shortcuts in the launcher's own package. Isolate
group identities from package and provider identity, and test refresh/removal
without duplicate or stale entries. This is a browse and select recovery,
not another forecast, provider install, bind, or permission route. Do not
invent the conditional Station Board or Assistant voice groups.
