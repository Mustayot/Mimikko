# Daily Share on returning to Services (P9.1-0)

**Provisional #12/#13/#18.** This is the horizontal Home → Services return
with the same attached Daily Share card, not the foreground return from its
reader or a new card binding.

[Verified, L3 static] [ServicePageImpl.gK](../../reference/source/com/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/ServicePageImpl.java#L77-L84)
recognizes the Services scroll-in event.
[The Services provider dispatcher](../../reference/source/com/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/b.java#L200-L205)
notifies the registered cards.
[DailyShareCardProvider.ahi](../../reference/source/com/mimikko/mimikkoui/information_feature/function/dailyshare/DailyShareCardProvider.java)
refreshes the existing card. Its
[presenter](../../reference/source/com/mimikko/mimikkoui/information_feature/function/dailyshare/b.java)
compares Shanghai civil days and returns an old back to the front. This is
not a claim about installed official 2.7.6.

[Provisional] The maintained card checks the date on its first eligible
draw after the same window settles on Services. It keeps a same-day back,
but does not expose yesterday's article after the return. The check does not
start a reader, fetch an article or change the open reader. A deliberate
tap still reveals the current local passage; another deliberate tap opens
that exact local item. Passive refresh requires the exact attached Services
page at its native scroll anchor in normal Workspace, with no active touch
or page transition. A finger can abort an inbound fling, leaving the pager
to publish matching current and next indices before the viewport reaches
its settled position. These early indices cannot consume the entry check.
The existing click qualification is unchanged. Detaching the
card removes its observer; stale attachment callbacks cannot qualify a
later visit. This adds no periodic clock sampling, new cards or storage.

[Verified, host] Run
`python3 -B tests/ci/test_my_assistant_entry.py MyAssistantEntryTest.test_service_and_home_routes_against_production_methods -v`.
The exact P9 row, card, catalog and reader ran with a fixed clock and
Android peers. Baseline kept the old back after a settled return without a
window or attachment change. The candidate covers same-day retention, the
Shanghai day boundary during a horizontal return, both presentation profiles,
a retired observer, and a new deliberate reveal followed by the reader.
Set `MIMIKKO_PINNED_DAILY_PAGER` to the materialized pinned
`PagedView.java` (beside `Workspace.java`) to exercise its actual
intercept, scroller-abort, index and transition-end methods. The prior
checkpoint reset too early if midnight preceded the index publication,
and missed the real entry if midnight happened while the finger held
the partially visible page. The updated probe also covers a finger held
at the anchor, a rest frame off the anchor, and a recycled row.
Installed pager callbacks and official paired comparison: **NOT_RUN**.
