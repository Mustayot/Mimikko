# M309 local weather city setup

This **provisional** #13 slice recovers manual city setup and return without
restoring the original widget provider or a forecast source.

## Source and entry boundary

- [M309 CityPickerActivity](../../reference/source/com/mimikko/mimikkoui/city_picker/CityPickerActivity.java)
  initializes browse/search/clear/empty views, and returns a picked city only on
  selection. Back returns without one. [HotCityGridAdapter](../../reference/source/def/HotCityGridAdapter.java)
  defines the nine popular city names and their exact order. The original
  [DBManager](../../reference/source/def/DBManager.java) searches a wider
  bundled index by name and pinyin. The maintained picker uses only the nine
  source-defined rows, with searchable names and conventional pinyin aliases;
  it does not copy or load the city database.
- [WeatherPluginProvider](../../reference/source/com/mimikko/mimikkoui/weather_widget_feature/provider/WeatherPluginProvider.java)
  launches the original M309 for a pending plugin, receives its result and
  requests a refresh. The original default P9 grid is not that route. In the
  maintained app, the visible **Services → Weather settings** footer is a
  provisional, app-owned entry outside the persisted P9 card grid and outside
  the debug sample deck. No default card, card key/order, widget configuration
  flow or Android provider lifetime changes.

## Local result

Open from a settled Services page, choose a city, and return to the same
settings window. Browse/clear returns to the nine source-ordered favorites;
a nonmatching search reports no result. Selecting a city saves its recognized
key, changing cities replaces it, and explicit Clear removes it. Cancel,
Back, dismissed owners and a late result do not write. Reopening or cold
starting reads the same private choice; a missing, unrecognized or malformed
key does not select a default. Both dialogs are retired on Services detach
or disposal. The two development/sample preference keys are separate and are
never read by this route.

Current location is not used and no location permission is requested. No
forecast, invented temperatures, last-update time, cache population, online
refresh or historical city coverage is claimed. A real data route requires a
separately qualified provider and provenance; no network, legacy backend
or fixture data is used here. The picker uses the existing native dialog
theme and narrower/scaled views list cities in order instead of squeezing
the three-column browse row.

## Evidence and pending runtime comparison

The focused `run-weather-cities-probe.py` and `run-weather-owner-probe.py`
controls exercise exact production search/key rules and the settings
write, clear, dismissal and owner guards. Source comparison uses only the
existing Java/text resource evidence. Actual Android picker rendering, IME,
Back/focus and process restart, and paired official 2.7.6 remain **NOT_RUN**.

On an authorized disposable Android profile, open Services → Weather settings
with location denied. Check unsaved Back, clear query, no match, explicit
pick/replace/clear, settings return, and cold reopen. Remove or rebind the
Services owner while the picker is open and check it cannot save through the
retired window. Verify that the six P9 cards and the development deck are
unchanged, no sample is shown, and there is no provider or network action.
