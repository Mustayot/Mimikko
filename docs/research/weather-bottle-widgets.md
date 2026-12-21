# P8 Weather Bottle recovery

This workstream compares the two ordinary Weather Bottle variants against the
frozen L3 source. Official 2.7.6 and installed Android evidence are NOT_RUN.

## Donor behavior

- [Widget groups](../../archived/decoded/res/xml/v.xml) separate both Weather
  Bottles from the two Weather and time cards.
  [Fixed spans](../../archived/decoded/res/xml/r.xml) are 2 × 3 for BottleIn
  and 1 × 3 for BottleOut, including the corresponding minimums. The
  [catalog provider](../../reference/source/com/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/c.java)
  gates the assistant and StationBoard separately, not the two bottles.
- [BottleIn](../../reference/source/def/BottleInWeatherTimePlugin.java) and
  [BottleOut](../../reference/source/def/BottleOutWeatherTimePlugin.java)
  use [inside labels](../../archived/decoded/res/layout/m1.xml) and
  [below-bottle labels](../../archived/decoded/res/layout/m2.xml),
  respectively. Their panel has a permanent bottle background. Both open
  the picker from a bottle tap when the presenter cannot refresh.
  They show no clock or calendar.
- The shared [weather plugin base](../../reference/source/com/mimikko/mimikkoui/weather_widget_feature/plugins/base/b.java)
  marks configuration required before placement and throttles panel taps.
  The forecast-dependent imagery is distinct from the bottle backdrop.

## Implementation boundary

Reuse the native Widgets/AppWidget host already shipping for Weather and
time, with exact local type spans and separate per-provider, per-instance
configuration. Open M309 only for a bound widget; a pending Back cancels
placement and an installed Back preserves the selected city. Display that
city with an explicit forecast-unavailable state, not invented weather or
an artificial clock. Preserve launcher profile, widget ID and revision
guards. Keep ordinary Android binding and other providers' existing handling.

No weather refresh, remote data, location, account, VIP route, new
permissions, legacy bridge or existing city migration is in this slice.
The ordinary Widgets picker [now groups the two cards in a separate native
shelf row](widget-families.md) while retaining their individual private Android
provider entries. It does not use the original plugin loader.
The visible shape adapts the 120 × 267 dp bottle to the available native
slot. The ordinary fallback vector also supplies independent native preview
entries. The isolated local Classic resource overlay validates and uses the
three exact frozen [bottle backdrop](../../archived/decoded/res/drawable-xxhdpi/tr.png)
and [inside](../../archived/decoded/res/drawable-xxhdpi/a2l.png) /
[below](../../archived/decoded/res/drawable-xxhdpi/a2m.png) picker images.
Partial input retains all fallbacks; background forecast and emoji
payloads are not staged. The actual panel's offline labels, distinct
widget names and narrow-window scaling are provisional adaptations,
not matched original rendering.

## Focused controls

The previous ordinary build did not list either provider. The actual
pending-drop branch treated the 2 × 3 entry as an unconfigured third-party
widget. The previous native span initializer calculated 2 × 5 rather than
2 × 3 on the short test profile. The candidate exercises the real provider
and picker code with Android seams: retained city after cold provider rebind,
independent picture variants and IDs, canceled editor, no retained city
after deletion and reuse, stale picker/revision, and horizontal appearance
limited to its original provider. The drop and native initializer probes
exercise two fixed sizes, bound-only startup, cancel, vacancy, replaced or
foreign provider, malformed result and the ordinary/resize fallback.
SDK 35 AAPT2 linked both the ordinary resource slice and the exact three
hash-checked local overlay inputs, and compiled R plus the eleven real
Weather provider/picker Java sources against that SDK. This is not a
Gradle app build or device rendering check.

On an authorized disposable Android launcher, add each Bottle from Widgets,
cancel and retry a drop, then choose two independent cities. Revisit both
cards with Back, change one, cold-reopen and delete it. Compare both layouts,
localized clipping, system Back, TalkBack, focus and installed provider
behavior with L1 separately. Forecasts, exact condition/emoji images, device
behavior and paired official 2.7.6 are NOT_RUN.
