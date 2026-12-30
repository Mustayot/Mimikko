# M309 local weather city setup

This **provisional** #13 journey recovers manual city browse, search, pick
and return. The Home clock uses the same browser but owns a separate
choice per widget. Forecasting is not available.

## Source and entry boundary

- [CityPickerActivity](../../reference/source/com/mimikko/mimikkoui/city_picker/CityPickerActivity.java)
  initializes a browse list and a separate search list, clears back to browse,
  jumps using the first pinyin letter, and returns a picked city only on
  selection. Back returns without one. [HotCityGridAdapter](../../reference/source/def/HotCityGridAdapter.java)
  defines the nine popular city names and their exact order.
- [DBManager](../../reference/source/def/DBManager.java) reads the source
  [city index](../../archived/decoded/assets/china_cities.db), searches name
  and pinyin and compares the first pinyin letter when sorting. The exact
  archived input has 374 distinct city names and pinyin keys, grouped into
  22 sections. The maintained browser keeps the source alphabetical groups
  and stable ID order within each group. The [index rail](#browse-search-and-return)
  applies to the full-screen picker. Search matches literal
  substrings instead of treating user-entered punctuation as wildcards.
- [WeatherPluginProvider](../../reference/source/com/mimikko/mimikkoui/weather_widget_feature/provider/WeatherPluginProvider.java)
  launches the original M309 for a pending plugin, consumes its result and
  requests a refresh. The normal P9 grid is not that route. **Services →
  Weather settings** remains a provisional app-owned entry outside the
  persisted P9 card grid and debug sample deck. Existing M147 editor
  order, add/remove, visibility and return are separate; no live
  provider, default order, widget configuration or Android provider lifetime
  changes here.

## P8 weather and time

[verified, L3 static] `WeatherPluginProvider` binds an instance and routes
its city tap to M309. [LauncherWeatherTimePlugin](../../reference/source/def/LauncherWeatherTimePlugin.java)
binds the time, date, weekday and city in [m0](../../archived/decoded/res/layout/m0.xml);
[qg](../../archived/decoded/res/drawable/qg.xml) defines a white 36 dp radius panel.
[AbsWeatherPluginPresenter](../../reference/source/com/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter.java)
uses local HH:mm and MM月dd日; the launcher presenter supplies the weekday.

[verified, L3 static] The horizontal clock's [metadata](../../archived/decoded/res/xml/r.xml)
sets a 4 × 1 minimum and no resize mode. Its [styleable mapping](../../reference/source/com/android/launcher3/ba.java#L5024-L5035)
joins the full-width flag, and the [original widget manager](../../reference/source/com/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/a.java#L67)
uses the active grid column count as its initial width.

[provisional] **Widgets → Weather and time** adds a standard Android
Home widget, not the old private plugin bridge. Like L3
[base.awb()](../../reference/source/com/mimikko/mimikkoui/weather_widget_feature/plugins/base/b.java),
Mimikko opens the private city picker after a successful Android binding
and before placing this widget. Toolbar and system Back both cancel the
pending drop. The toolbar follows [d4](../../archived/decoded/res/layout/d4.xml)
and [CityPickerToolbar](../../reference/source/com/mimikko/mimikkoui/city_picker/CityPickerToolbar.java):
a centered title and a leading Back control that finishes without a result.
The local icon uses the theme indicator and an accessible button; exact
art and geometry remain unverified. A returned
choice must still pass the ordinary host profile, provider, ID and vacancy
checks. A new horizontal clock from Mimikko's picker requires one
completely vacant row and cannot shrink to four cells within a wider row.
Grids narrower than four columns omit it from Widgets. Binding and city
return both recheck the current row width; a changed grid declines the old
placement rather than moving anything or rewriting previously saved widgets.
The accepted newer Home placement records the original non-resizable
footprint. The [L3 parser](../../reference/source/com/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/a.java#L161-L174)
defaults resize mode to 0; the exact horizontal row in r.xml does not
override it. Only the already accepted, exact current-profile horizontal
placement after city selection writes a bit in the same Favorites row.
No preference, schema change or reverse qualification of older clocks:
unmarked saved clocks still resize and keep their actual saved rectangle.
Other providers, Tall and Bottle behavior, and Android's external
AppWidget provider metadata are unchanged. A different launcher can
still add the clock without an initial city; tap its panel to configure it.

The owned Home host uses the saved item's actual width and height as both
drag minima, so a later native move to a vacant row keeps its rectangle.
A partial gap never authorizes shrinking it. This minimum is set when the
exact model option is decoded, before the native host decides between a
live binding and a still-draggable placeholder (including safe mode or a
failed inflation). Pending and live forms use the same saved rectangle.
A later layout change does not silently rewrite that recorded footprint
or add a migration.
The native touch resize-frame handoff and accessibility Resize both
exclude the marked instance; Move, city reconfiguration and removal
remain independent. No Android permissions or new weather calls.
TextClock displays local time and date without polling. Tap an existing
panel to change its city. The picker holds the exact installed widget and revision, ignores
superseded rows, and saves only a selected public city name and its
Romanized label. Back leaves the choice alone. Removing an instance
retires its choice. No city is copied to or from Services. The remote
layout adapts the original panel to two text columns; the forecast is
explicitly unavailable, not a sample. Temperature, live condition art and other plugin variants are not part
of this clock. The optional [local Classic picker preview](#local-classic-clock-previews)
does not alter the installed clock layout.

[L3 LauncherWeatherTimePlugin.avF] and the base presenter's time receiver
change the panel and label palette at 08:00 and 20:00 **device-local** time,
independently of city selection. The `qg`/`qh` 36 dp panels resolve to white
and `mc` (#ff424451); labels use `dn` (#ff333333) and `md` (#ffffe72e).
The maintained clock uses these colors on initial render and when the
native Home widget host observes a boundary or relevant clock change.
A phase-only update intersects the installed provider and current host
IDs and leaves each city's revision and picker intent untouched. A repeated
tick or unrelated action does not rebind the card. The receiver retires
with the visible host; there is no background alarm or forecast request.
External launchers get current colors when the provider renders, not this
Home-only live appearance callback.

The original date and weekday are separate labels: `MM月dd日`, then a
16 dp gap and `星期日` through `星期六`. The base presenter emits a single
weekday character (日/一/二/三/四/五/六). The
[launcher bridge](../../reference/source/def/ProviousWeatherTimePluginPresenter.java)
wraps it in `dateformat_date_week` (0x7f120122, decoded string `h5`:
`星期%1$s`) before binding the label. The native `TextClock` uses
`星期EEEEE` for zh-CN, with an English short-day adaptation, and keeps the
source 24-hour clock. Host formatting controls cover all seven days;
measure actual Android rendering, large text and layout before claiming
parity. The independent city and picker flow above is unchanged.

[L3 LauncherWeatherTimePlugin.avF]: ../../reference/source/def/LauncherWeatherTimePlugin.java

[verified, isolated] `python3 -m unittest discover -s tests/ci -p test_weather_clock.py`
checks the resource and manifest wiring and runs provider and picker
code with Android doubles. Controls include two instances, a changed
index, stale picker revisions, pause/detach, deletion and ID reuse.
The extracted HostedWidgets.advance method with production WidgetDrop
checks setup, cancellation, lost placement, stale grid width, mismatched
results and other providers. The [native allocator probe](../../tests/analysis/run-tall-weather-span-probe.py)
executes the pinned picker filter, provider size initialization, new-drop
constructor and vacancy allocator: excludes three columns, accepts one
complete row at widths four through seven, and refuses smaller gaps without
reordering neighbors. The same probe accepts the validated canonical Launcher3 source archive
as an alternative to a pinned Git checkout. It runs the exact native
post-move callback, per-row model writer/reader, host drag bounds and
accessibility entry points. The previous attached move incorrectly
offered a resize frame for the fixed instance. The candidate keeps its
4–7-cell saved width after recreation, declines both touch and
accessibility resize, rejects invalid provider/profile/ID origin bits,
and retains the editable legacy clock on the same provider. The native placeholder,
no-shuffle allocation and placement-writer probe reproduced one 5×1 → 4×1
write with unavailable binding before the repair. On the repaired path it
checks missing/uninflatable binding and safe mode, then a valid full-row
move and later live bind; unmarked and foreign pending rows retain native
behavior. The exact synthetic write values reopen a disposable SQLite
favorite at 5×1 on its new row, while the previous refused drop produces
no write. The pending-drop probe confirms only the accepted horizontal
case creates the option, with no placement on Back, stale geometry or
invalid results. This is not a run of the Android content provider,
device widget binding or official L1 pair.
[unverified] Exercise the actual Widgets picker, grant and refusal, city
choice, locale and timezone changes, rebind after restart and removal on
Android. Neither host controls nor static L3 evidence establishes L1 parity.

## P8 tall Weather widget

[Verified, L3 static] The ordinary Weather group in [v.xml](../../archived/decoded/res/xml/v.xml)
lists `PreviousWeatherTimePlugin` alongside the horizontal
`LauncherWeatherTimePlugin`. [r.xml](../../archived/decoded/res/xml/r.xml)
sets the old variant's default and minimum footprint to 1 × 3 with no
resize mode. The picker gates the station variant and the Servant board
separately in [MimikkoSpecWidgetsProvider](../../reference/source/com/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/c.java).
The [vertical m3 layout](../../archived/decoded/res/layout/m3.xml) and
[PreviousWeatherTimePlugin](../../reference/source/def/PreviousWeatherTimePlugin.java#L55-L171)
bind local time, date, weekday and city in order and open M309 at the city
label. A zero condition image hides that image. The 86 × 258 dp inner
graphic and pink ink are static resource evidence, not installed measurements.

[Provisional] **Overview → Widgets → Weather and time (vertical)** exposes
the tall clock through its own private standard Android AppWidget provider.
Mimikko keeps the exact 1 × 3 footprint independently of cell dimensions;
other launchers receive approximate dp size and modern target-cell hints.
This does not revive the original private plugin container. Horizontal
and vertical clocks keep separate private stores inside the same
per-component/provider-ID, installation, revision and foreground city
selection fences. Mimikko still asks Android for binding, requires an
owned M309 visit before Home placement, and revalidates the same provider,
profile, slot and result on return. Dismissing the pending visit does not
place anything. An existing tall card reopens only from its city label.
The weekday/date use local time; no forecasts, locations, VIP behavior,
background polling or role/provider access are added. Weather unavailable
is a real status, not a dummy temperature. The [local Classic picker
preview](#local-classic-clock-previews) is optional and does not change
the live layout or restore forecast refresh.

[Verified, host] [The original widget/city probes](../../tests/ci/test_weather_clock.py)
execute the real drop advance hook, provider and picker with API doubles.
The preceding route did not open the city picker for the tall component.
Both types now cover grant, cancel, full/missing slot or changed provider,
foreign IDs and exact successful placement. Additional controls exercise
two tall instances, a retained horizontal city, cancellation after
placement, cold provider rebind, deletion, ID reuse and independent
disable. The [native span probe](../../tests/analysis/run-tall-weather-span-probe.py)
executes the pinned Launcher3 span initializer on small and tall grids,
checks the two fixed axes and keeps ordinary/foreign/resizable providers
on the inherited calculation. The standalone audit admits only these two
named private clock receivers with their exact update action and each one's
own metadata; it rejects cross-wiring and export. Android widget display, Android binding/drop
and cold process behavior, TalkBack and paired official 2.7.6 are **NOT_RUN**.

## Local Classic clock previews

[Verified, L3 static] [P8 picker mapping r.xml](../../archived/decoded/res/xml/r.xml)
assigns `a2k` to the horizontal clock and `a2n` to the tall clock. The
horizontal [m0 layout](../../archived/decoded/res/layout/m0.xml) also has
an independent trailing `a37` decoration. The tall
[m3 layout](../../archived/decoded/res/layout/m3.xml) fits `a46` under
the text with the original pink tint.

[Provisional, local Classic only] The isolated debug profile registers
only the two exact archived picker images with both matching providers.
They are static picker thumbnails, not actual weather or installed widget
content. The generated metadata adds only `previewImage` to the maintained
provider file; it takes the current size, resize, binding and initial-layout
attributes unchanged. Both live layouts remain byte-identical to stock;
no weather data, location, network, permission or update path is added.
When either preview is missing, both components stay stock. Corrupt or
unexpected supplied preview bytes reject the opt-in projection.

**Live decoration deferred.** Do not infer spare space from a phone
width class or the current new-placement policy: existing saved widgets
can be narrower. At the maintained 250-dp horizontal metadata width the
stock 3:2 live columns leave 114 dp for the left column after the 12-dp
outer and 48-dp panel padding. A third 1.5-weight art slot would leave
87.7 dp, less than even the measured 89.65-dp default `23:59`.
The tall stock text column loses 6 dp to horizontal padding, and `a46`
has opaque marks across the center where live labels can appear.
Neither proposed live decoration has a verified nonoverlap region.

[Host model, not Android measurement] This reproduces the text-only
minimum widths (dp, rounded up) with local Roboto Regular and Pillow;
pass the path to that font. It does not certify the layout at every
locale, font or viewport, nor does it change the supported sizing.

```python
from math import ceil
from PIL import ImageFont
import sys

for scale in (1, 1.25):
    w = lambda sp: ImageFont.truetype(sys.argv[1], int(sp * scale * 100)).getlength("23:59") / 100
    print(scale, ceil(60 + w(36) * 5 / 3), ceil(60 + w(36) * 6.5 / 3), ceil(6 + w(24)))
```

Results are horizontal stock **210/247 dp**, rejected third-slot
model **255/303 dp**, and tall stock **66/81 dp**, at default and
125% font sizes. The tall 56-dp metadata hint is not proof that it
fits that text. This preview change preserves, rather than purports to
fix, all existing live text geometry and night colors.

[Verified, host] `python3 -m unittest discover -s tests/ci -p test_local_weather_clock_art.py`
executes the production projection on both exact retained resources.
It verifies no live layout files are generated, exact attribute retention
(including native cell size and resize settings), partial fallback, and
invalid-input rejection. Ordinary, Settings preview and fixture builds
do not project these inputs. Android resource linking, actual picker
rendering and paired 2.7.6 remain **NOT_RUN**.

## Browse, search and return

[verified, L3 static] The [original layout](../../archived/decoded/res/layout/ag.xml)
stacks separate all-city and search lists, a 120 dp centered overlay and
the trailing index. [SideLetterBar](../../archived/decoded/smali_classes2/com/zaaach/citypicker/view/SideLetterBar.smali)
maps Down and Move by height to location, popular and A–Z. Its overlay
clears on release. [CityListAdapter](../../reference/source/def/CityListAdapter.java)
inserts the two headers before mapping a letter to its first city.
The 36 dp width, 12 sp letters, two grays, 48 sp overlay and translucent
rounded shape come from nb/na, dj/dk and [ch](../../archived/decoded/res/drawable/ch.xml).
These are not measurements of official 2.7.6.

[provisional] P8 opens the [full browser](../../app/src/main/java/org/mimikko/launcher/assistant/WeatherCityBrowser.java).
Slide along the [rail](../../app/src/main/java/org/mimikko/launcher/assistant/WeatherCityRail.java)
to jump, without picking. Empty letters show the overlay without sending a
negative list position. Location jumps only to the unavailable notice.
Cancel, another pointer or losing focus ends the scrub. Short windows,
accessibility services and the smaller Services dialog retain the larger
horizontal buttons. Search covers rather than replaces the browse list;
Clear reveals that list without resetting it to the first row. Only the
visible list can return its exact current city. Back from the picker
leaves an installed widget unchanged or cancels a pending drop.

[verified, host] The former single adapter failed the clear-after-jump
regression. The index probe below exercises the production touch and list
handlers with view doubles: all 28 positions, 22 populated sections, 374
name selections, canceled drags, stale items and a retired owner. The
widget tests also cover a non-popular selection, provider recreation,
locale change and Back on a second visit. This is not Android execution.

[unverified] On a disposable Classic installation, bind two clocks. Drag
to X, search, clear and compare the actual scroll offset. Select Xi'an,
reopen and cancel another search; cold start and compare both clocks and
Services. Repeat with the keyboard open, touch exploration and rotation.
Android input, typography, display geometry, recreation and paired L1
remain NOT_RUN. No forecast or location request is part of this route.

## P8 city-picker continuity across a configuration change

[Verified, L3 static] The original full-screen `CityPickerActivity` and
`ag.xml` retain separate browse and search list instances behind the
editable query. A tap returns a city; Back returns no result. Its archived
manifest requests portrait. Preserving an in-progress selection journey
through a modern host resize, rotation or configuration recreation is a
compatibility adaptation, **not** an observed original rotation behavior.

[Provisional] While configuring a pending drop or editing an installed
clock, a recreated activity with the same live widget ID and revision
continues the typed search and caret selection. Native list state is kept
separately for the search results and the covered browse list, so Clear
can take the user back to the previous browse position. The immutable
city index is reused when already loaded; if it was still loading the new
activity resolves its current query. No activity, view or listener is retained, and no device location is read. It is not written to
widget preferences, files or saved-instance state. A fresh launch, process
death or a different widget/generation starts a fresh search. Only an
explicit current city tap can persist a choice; Back still cancels.

[Verified, host] The baseline failed when the picker was recreated during
a search. The focused widget lifecycle and pending-drop tests pass, as does
the synthetic index/browser probe, including independent scroll anchors,
cursor recovery and Cancel without writes. Actual Android list layout and
IME, rotation/resizing, process death and paired official comparison:
**NOT_RUN**.

## Ordinary debug offline catalog

For Services, the per-widget picker and the M188 Region field, ordinary debug uses only the 374 name/pinyin
pairs in ID order from the repository's existing city database. The packaged UTF-8
projection is 5,812 bytes, SHA-256
`664874c1e8884a0a3f7ddbe42993bc56eb983bdd9eaa9b4f5cbd7d4fbde2593e`.
Both the input and output are pinned. No duplicate table or generated record list is
tracked, and no upstream AAR, location SDK, database or weather client is packaged.
See [CityPicker attribution](../../THIRD_PARTY_NOTICES.md#citypicker-weather-index).
Sparse local builds lacking the source have limited coverage; bad source bytes do
not qualify, and a missing or invalid runtime catalog cannot erase a saved selection.
The M188 Region route uses the same checked local loader without changing
weather settings or committing a profile before the parent form's Save.
The nine popular choices stay in
their original order. Installed Android interaction and paired 2.7.6: NOT_RUN.

## Qualified input and local result

The explicit local Classic debug profile can include the single frozen
13,312-byte city database from the existing archive, verified by SHA-256
`4300e196d13a6e13805ab11e67eb484e4d95362f2ab153491e0f57eda45c358d`.
The opt-in Gradle rule writes only generated debug build inputs. It never
adds a maintained payload or an archive copy to Git. Runtime verifies the
same bytes in an app-private temporary file, opens SQLite read-only, loads
only name and pinyin, then closes and removes the temporary file. Nothing
queries the legacy service or location. Missing or unqualified data keeps
just the nine source popular cities, with the limited coverage shown
explicitly. The exact catalog is not combined with separately invented rows.

On a settled Services page, the picker shows the popular cities and, with
the qualified index, the original names by letter and a quick way to jump to
each actual section. Typing filters by Han name or pinyin, Clear restores the
browse sections, and an empty search result is separate from a still-loading
or unavailable index. The original list is recycled during scrolling. The
native dialog and compact hot-city grid remain provisional presentation,
with an ordered list on narrower/scaled screens.

Each accepted selection returns to the same settings window and persists
only its exact key. Existing popular-city keys still work. Cold reload
resolves original indexed keys through the same qualified dataset. When
that asset is missing, the settings row states the saved choice is
unavailable, retains it by default, and still offers explicit Clear. Back,
Cancel, stale picks, retired dialogs and index completion do not write.
No default city is inferred; the development sample preferences remain
separate. No forecast, temperature, last-update state, location permission,
cache population, backend or provider availability is implied.

## Evidence and runtime gaps

- `python3 -B tests/analysis/run-weather-index-probe.py --original`
  checks the exact catalog, nonfavorite search/selection and cold identity,
  first-letter order/jump, missing/invalid input and late query behavior.
  The original switch requires the already available Git blob and uses
  disposable host files; omit it to run the synthetic/fallback controls
  alone.
- `run-weather-owner-probe.py` checks actual production method guards with
  isolated JVM doubles: current picker ownership, Back/Cancel, storage,
  stale catalog clicks, cold restore, explicit clear and detach. Scoped
  API 35 Java and AAPT2 resource compilation target only the M309 slice.
- Actual Gradle profile packaging, Android rendering/IME, keyboard focus,
  Android cold process restart, and paired official visual comparison
  remain **NOT_RUN**.

On an authorized disposable Android profile, open Services → Weather
settings with location denied. On a local Classic package, jump to X from
browse, search for `西安` or `xian`, clear back to browse, pick, return and
cold-reopen. Back from a new query must not change the saved choice.
Compare an ordinary package for truthful nine-city fallback, and leave or
rebind Services with the picker active: no retired callback may persist
a selection. The six P9 cards and development deck should remain unchanged,
with no sample data or new widget/network action.
