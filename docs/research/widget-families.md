# P8 built-in widget families

**PROVISIONAL #13/#33.** In the ordinary Widgets catalogue from Home Overview
or the separate Bottom panel, browse the two built-in Weather groups before
the normal alphabetized Android package rows. Installed Android and paired
official 2.7.6 are NOT_RUN.

## Frozen donor

- [Group list](../../archived/decoded/res/xml/v.xml) lists two local Weather
  families before conditional Station Board and Assistant voice families.
  The first 兽耳天气 group has 1 × 3 Previous Weather then 4 × 1 Launcher
  Weather; the second has 2 × 3 BottleIn then 1 × 3 BottleOut. Both have
  section identifier M.
- [Widget metadata](../../archived/decoded/res/xml/r.xml) supplies these spans
  and individual preview bindings. [The native donor adapter](../../reference/source/com/android/launcher3/widget/h.java)
  prepends its custom groups ahead of the normal alphabetized package rows,
  and uses their supplied member order rather than sorting them by cell size
  or label. [The donor provider](../../reference/source/com/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/c.java)
  omits empty or gated groups.

## Maintained path

The actual [pinned Widgets adapter and diff](../../app/launcher3.patch) use
a [presentation-only partition](../../app/src/main/java/com/android/launcher3/widget/ClassicWidgetFamilies.java)
of the installed model. The two group headers share the donor's Chinese
label and M section but have distinct row identities for insert, refresh and
removal. The English label and the app icon instead of the plugin header art
are maintained adaptations. Built-in rows reuse the exact native widget
items, including existing previews, size, component and profile. An absent
provider contributes no tile; an empty group has no row. No provider or
permission is created. Package-specific Widgets popup requests get an
unpartitioned, independently filtered snapshot; normal rows, including any
unrelated launcher-package shortcuts, keep their stock order and behavior.

A rebinding holder clears prior built-in preview requests and placement tags
before showing its replacement. The tray's existing WidgetCell, long-press
or accessibility action, Back and configuration/placement owner remain in
charge. This does not change weather, local city settings, binding grants,
storage, or the conditional Station Board and Assistant voice groups.

## Evidence and next comparison

The [pinned native probe](../../tests/analysis/run-widget-families-probe.py)
uses actual adapter, diff, row and item-comparator source with synthetic
Android Views and widget items. The pristine adapter fails its first grouped
shelf assertion; the applied overlay passes 20 controls for both families,
provider handoff through cell listeners, external row and popup isolation,
same-component replacement, group removal, and reopen. The separate CI
partition test verifies identities, scope, duplicates and absent providers.
The real native binding-to-provider/drag operation, accessibility focus and
on-device wallpaper or preview pixels are not measured by these controls.
The existing P8 result, span, and provider/picker probes remain separate.

On an authorized disposable Android installation, enter Widgets from both
ordinary routes; browse both groups and an external package, then Back and
reopen. Drag or use accessible Add on each built-in variant, cancel once
at city setup and confirm once, then compare cold Home and independent city
ownership. Compare row layout, section bubbles, horizontal preview scrolling,
TalkBack, rotation and app popup against separately pinned official 2.7.6.
