import unittest
from pathlib import Path
import xml.etree.ElementTree as ET


ROOT = Path(__file__).resolve().parents[2]
LAYOUTS = ROOT / "app" / "src" / "main" / "res" / "layout"
DONORS = ROOT / "archived" / "decoded" / "res" / "layout"
NS = "{http://schemas.android.com/apk/res/android}"


def read(directory, name):
    return ET.parse(directory / (name + ".xml")).getroot()


def ids(root):
    return [view.get(NS + "id") for view in root.iter() if view.get(NS + "id")]


def attr(test, element, **expected):
    for name, value in expected.items():
        test.assertEqual(element.get(NS + name), value, name)


class ServicesEditorResourcesTest(unittest.TestCase):
    def test_original_full_height_weight_and_fixed_done_outside_scroll(self):
        original = read(DONORS, "bo")
        panel = read(LAYOUTS, "service_edit_panel")
        self.assertEqual(panel.tag, original.tag)
        self.assertEqual(len(panel), 2)
        for key in ("orientation", "fitsSystemWindows", "background"):
            self.assertEqual(panel.get(NS + key), original.get(NS + key))
        listing, done = panel
        self.assertEqual(listing.tag, original[0].tag)
        attr(self, listing, layout_height="0dp", layout_weight="1",
             paddingTop="20dp", paddingBottom="20dp", clipToPadding="false",
             overScrollMode="never")
        self.assertEqual(done.tag, "Button")
        attr(self, done, id="@+id/service_edit_done", text="@android:string/ok",
             minHeight="48dp", paddingTop="8dp", paddingBottom="8dp")

    def test_distinct_donor_headers_and_native_controls(self):
        header = read(LAYOUTS, "service_edit_header")
        attr(self, header, paddingStart="15dp", paddingEnd="15dp")
        attr(self, header[0], textSize="26sp", text="@string/service_grid_edit")
        attr(self, header[1], text="@string/service_grid_hint")
        section = read(LAYOUTS, "service_edit_section")
        attr(self, section, paddingStart="18dp", paddingTop="30dp", paddingBottom="6dp")
        item = read(LAYOUTS, "service_edit_item")
        self.assertEqual(ids(item), [
            "@+id/service_edit_handle", "@+id/service_edit_icon",
            "@+id/service_edit_item_title", "@+id/service_edit_item_desc",
            "@+id/service_edit_toggle", "@+id/service_edit_divider",
        ])
        visible = {view.get(NS + "id"): view for view in item.iter() if view.get(NS + "id")}
        for key in ("handle", "toggle"):
            button = visible["@+id/service_edit_" + key]
            self.assertEqual(button.tag, "ImageButton")
            attr(self, button, layout_width="48dp", layout_height="48dp", focusable="true")
        attr(self, visible["@+id/service_edit_icon"], layout_width="40dp", layout_height="40dp",
             importantForAccessibility="no")
        attr(self, visible["@+id/service_edit_item_title"], textSize="16sp")
        attr(self, visible["@+id/service_edit_item_desc"], textSize="13sp", layout_marginTop="5dp")
        attr(self, visible["@+id/service_edit_divider"], layout_height="1px")
