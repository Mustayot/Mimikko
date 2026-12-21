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
Acceptance should exercise real native span calculation and configuration
dispatch, then both providers' render/reopen, cancel/delete, cold-store and
ownership paths. Actual device and paired reference remain separate.
