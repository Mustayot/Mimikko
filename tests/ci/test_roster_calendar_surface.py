"""M219: trace the maintained Calendar to bc/gq/l0 without installing an APK."""
from pathlib import Path
import re
import unittest
from xml.etree import ElementTree as ET

ROOT = Path(__file__).resolve().parents[2]
LAYOUT = ROOT / "app/src/main/res/layout"
DONOR = ROOT / "archived/decoded/res"
PLANNER = ROOT / "app/src/main/java/org/mimikko/launcher/planner"
ANDROID = "{http://schemas.android.com/apk/res/android}"


def xml(path):
    return ET.fromstring(path.read_text(encoding="utf-8"))


def view(tree, name):
    return tree.find(f".//*[@{ANDROID}id='{name}']")


def attrs(node, fields):
    return tuple(node.get(ANDROID + field, "").replace(".0dip", "dp").replace(".0sp", "sp")
                 for field in fields)


class RosterCalendarSurfaceTest(unittest.TestCase):
    def test_bc_native_date_group_with_independent_return(self):
        source = xml(DONOR / "layout/bc.xml")
        self.assertEqual(xml(DONOR / "values/colors.xml").findtext("color[@name='c_']").upper(),
                         xml(LAYOUT.parent / "values/roster_calendar.xml").findtext(
                             "color[@name='roster_calendar_accent']"))
        target = xml(LAYOUT / "roster_calendar.xml")
        header = view(target, "@+id/roster_calendar_header")
        self.assertEqual(header.get(ANDROID + "minHeight"),
                         attrs(view(source, "@id/a44"), ("layout_height",))[0])
        area = view(header, "@+id/roster_calendar_date")
        self.assertEqual(attrs(area, ("focusable", "clickable", "minHeight")),
                         ("true", "true", "48dp"))
        for old, new, fields in (
            ("a38", "day", ("textSize", "layout_marginStart")),
            ("a4_", "month", ("textSize", "layout_marginTop")),
            ("a49", "weekday", ("textSize",)),
            ("a3l", "return", ("textSize", "layout_marginEnd")),
        ):
            candidate = view(header, "@+id/roster_calendar_" + new)
            self.assertEqual(attrs(view(source, "@id/" + old), fields), attrs(candidate, fields))
            if new != "return":
                self.assertEqual(candidate.get(ANDROID + "textColor"), "#FFFFFFFF")
        self.assertIsNone(view(area, "@+id/roster_calendar_return"))
        back = view(header, "@+id/roster_calendar_return")
        self.assertEqual(attrs(back, ("clickable", "focusable", "minHeight")),
                         ("true", "true", "48dp"))
        self.assertEqual(view(source, "@id/a3k").get(ANDROID + "visibility"), "gone")
        self.assertFalse(any(re.search(r"roster_new|roster_add", str(n.attrib)) for n in target.iter()))
        self.assertEqual(attrs(view(target, "@+id/roster_calendar_days"),
                               ("layout_height", "layout_weight")), ("0dp", "1"))

    def test_independent_native_week_strip_and_day_pager(self):
        target = xml(LAYOUT / "roster_calendar.xml")
        week = view(target, "@+id/roster_calendar_weeks")
        days = view(target, "@+id/roster_calendar_days")
        self.assertEqual("android.support.v7.widget.RecyclerView", week.tag)
        self.assertEqual("android.support.v4.view.ViewPager", days.tag,
                         "the M219 day view still waits for RecyclerView's idle snapshot")
        source = xml(DONOR / "layout/bc.xml")
        self.assertTrue(any(node.tag == days.tag for node in source.iter()))

    def test_16sp_return_has_readable_base_palette_contrast(self):
        header = view(xml(LAYOUT / "roster_calendar.xml"), "@+id/roster_calendar_header")
        back = view(header, "@+id/roster_calendar_return")
        self.assertEqual(header.get(ANDROID + "background"), "@color/roster_calendar_accent")
        background = xml(LAYOUT.parent / "values/roster_calendar.xml").findtext(
            "color[@name='roster_calendar_accent']")

        def luminance(color):
            self.assertRegex(color, r"^#FF[0-9A-F]{6}$")
            channels = [int(color[i:i + 2], 16) / 255 for i in (3, 5, 7)]
            linear = [c / 12.92 if c <= 0.04045 else ((c + 0.055) / 1.055) ** 2.4
                      for c in channels]
            return sum(value * weight for value, weight in zip(linear, (0.2126, 0.7152, 0.0722)))

        high, low = sorted((luminance(background), luminance(back.get(ANDROID + "textColor"))),
                           reverse=True)
        self.assertGreaterEqual((high + 0.05) / (low + 0.05), 4.5)

    def test_gq_and_l0_day_coords_task_dot_and_palette(self):
        source = xml(DONOR / "layout/gq.xml")
        week = xml(LAYOUT / "roster_calendar_week.xml")
        tile = xml(LAYOUT / "roster_calendar_day.xml")
        self.assertEqual(len(source.findall("include")), 7)
        self.assertEqual(attrs(week, ("orientation", "layout_height")), ("horizontal", "wrap_content"))
        self.assertEqual(attrs(tile, ("layout_width", "layout_weight", "paddingTop", "paddingBottom")),
                         ("0dp", "1", "10dp", "10dp"))
        donor_tile = xml(DONOR / "layout/l0.xml")
        donor_circle = next(node for node in donor_tile if node.tag == "RelativeLayout")
        target_circle = view(tile, "@+id/roster_calendar_date_cell")
        self.assertEqual(attrs(donor_circle, ("layout_width", "layout_height", "layout_marginTop")),
                         attrs(target_circle, ("layout_width", "layout_height", "layout_marginTop")))
        self.assertEqual(attrs(view(target_circle, "@+id/roster_calendar_cell_marker"),
                               ("layout_width", "layout_height", "visibility", "layout_below")),
                         ("2dp", "2dp", "gone", "@id/roster_calendar_cell_number"))
        java = (PLANNER / "ScheduleCalendar.java").read_text(encoding="utf-8")
        self.assertIn("for (int i = 0; i < 7; i++) dayTab(holder, 7 * position + i, i);", java)
        self.assertIn("int foreground = tab.isSelected() ? selectedAccent : Color.WHITE;", java)
        self.assertIn("accent = activity.getColor(R.color.roster_calendar_accent);", java)
        self.assertIn("this::setWeekAccent", java)
        self.assertIn("week.setBackgroundColor(customAccent == null ? accent : RosterSkin.CUSTOM_TOOLBAR_COLOR);", java)
        self.assertIn("number.setTextColor(foreground);", java)
        self.assertIn("mark.setBackground(circle(foreground));", java)
        self.assertIn("mark.setVisibility(tasks ? View.VISIBLE : View.GONE);", java)
        self.assertNotIn("dp(76)", java)

    def test_return_and_read_only_keep_distinct_owners(self):
        java = (PLANNER / "ScheduleCalendar.java").read_text(encoding="utf-8")
        owner = (PLANNER / "RosterView.java").read_text(encoding="utf-8")
        hint = (PLANNER / "ScheduleCalendarHint.java").read_text(encoding="utf-8")
        self.assertIn("new ScheduleCalendarHint(activity, (ViewGroup) body)", java)
        self.assertIn("surface.addView(calendar, -1, -1);", hint)
        self.assertIn("FrameLayout surface() { return surface; }", hint)
        self.assertIn("setView(hint.surface()).create()", java)
        self.assertIn("NotebookActions.secure(window);", java)
        self.assertRegex(java, r"taskList\.setOnClickListener\(v -> \{\s+if \(ownsWindow\(v\)\) close\(\);")
        self.assertIn("if (pages.selected() != pages.today()) select(pages.today(), true);", java)
        self.assertIn("child.isAttachedToWindow()", java)
        self.assertIn("v.getParent() != holder.content", java)
        self.assertIn("pages.browse(index);", java)
        self.assertIn("select(index, false);", java)
        self.assertIn("rows.accept(content, pages.date(position));", java)
        self.assertIn("if (calendar != opened) return;", owner)
        self.assertIn("calendarButton.requestFocus();", owner)
        self.assertIn("this::rows", owner)
        self.assertIn("// Calendar rows are read-only: no switch, distance, edit or swipe-to-delete.", owner)

    def test_services_and_home_resolve_the_same_roster_activity(self):
        source = ROOT / "app/src/main/java"
        services = (source / "org/mimikko/launcher/assistant/ServicePage.java").read_text(encoding="utf-8")
        home = (source / "com/android/launcher3/HomeShortcutPool.java").read_text(encoding="utf-8")
        owner = (PLANNER / "PlannerActivity.java").read_text(encoding="utf-8")
        self.assertIn("PlannerActivity.openRoster(launcher, quickOpenOptions(false))", services)
        self.assertIn("PlannerActivity.openRoster(home)", home)
        self.assertIn("public static void openRoster(Context context)", owner)
        self.assertIn("setContentView(R.layout.roster_home);", owner)
        self.assertIn("rosterView.bind(", owner)
