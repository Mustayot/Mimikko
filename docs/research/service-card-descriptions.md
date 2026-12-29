# M147 service descriptions

[Provisional #13/#33] In the original card editor, [the row adapter](../../reference/source/com/mimikko/mimikkoui/launcher_info_assistant/ui/cardedit/ServiceCardEditAdapter.java)
binds the selected provider's own `desc` in both Added and Available.
[DailyShareCardProvider](../../reference/source/com/mimikko/mimikkoui/information_feature/function/dailyshare/DailyShareCardProvider.java)
supplies `amway_service_card_desc` (0x7f120086, `cx`).
[QuickMenuCardProvider](../../reference/source/com/mimikko/mimikkoui/launcher_info_assistant/ui/quickmenu/QuickMenuCardProvider.java)
supplies the News, Wallpaper and Bangumi descriptions (0x7f12044c `a34`,
0x7f120451 `a39`, 0x7f120448 `a30`). The IDs resolve through the
[archived public table](../../archived/decoded/res/values/public.xml) to the
[archived strings](../../archived/decoded/res/values/strings.xml).

The maintained row used the same unavailable text for those four cards,
even though the current Services page shows a local Daily postcard or
opens its native News, Wallpaper or Bangumi activity. M147 now describes
each local destination in English and Simplified Chinese, in either
section. It does not copy the donor's claims about remote content,
catalog breadth or daily delivery. The Mimikko panel and Duty roster
retain their descriptions. Games still shows unavailable and acquires
no route. Binding changes no provider availability, card order, saved
layout, task flags or mount behavior.

[Verified, host] The [row replay](../../tests/ci/test_service_edit_descriptions.py)
executes the production row binder with the real editor session, recycles
the same holder across seven cards in each section, and checks the two
resource tables. The predecessor marked each of the four local cards
unavailable in both sections. Installed layout, translation fit,
TalkBack and paired official 2.7.6 are **NOT_RUN**.
