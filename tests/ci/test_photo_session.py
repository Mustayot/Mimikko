"""Source-only configuration and privacy contract for the local Photo activity."""

from pathlib import Path
import unittest
from xml.etree import ElementTree as ET


ROOT = Path(__file__).resolve().parents[2]
ANDROID = "{http://schemas.android.com/apk/res/android}"
PHOTO = "com.android.launcher3.PhotoActivity"
ORIGINAL = (
    "com.mimikko.mimikkoui.photo_process.album.ui.CameraActivity",
    "com.mimikko.mimikkoui.photo_process.durban.DurbanActivity",
)


def activity(manifest, name):
    matches = [node for node in ET.parse(ROOT / manifest).findall("application/activity")
               if node.get(ANDROID + "name") == name]
    if len(matches) != 1:
        raise ValueError("Missing or duplicate photo activity")
    return matches[0]


class PhotoSessionTest(unittest.TestCase):
    def test_local_session_handles_only_the_original_declared_changes(self):
        for name in ORIGINAL + (PHOTO,):
            with self.subTest(activity=name):
                manifest = ("app/src/main/AndroidManifest.xml" if name == PHOTO
                            else "archived/decoded/AndroidManifest.xml")
                row = activity(manifest, name)
                self.assertEqual(row.get(ANDROID + "screenOrientation"), "portrait")
                self.assertEqual(set(row.get(ANDROID + "configChanges", "").split("|")),
                                 {"keyboardHidden", "orientation", "screenSize"})
                if name == PHOTO:
                    self.assertEqual(row.get(ANDROID + "exported"), "false")
                    self.assertEqual(len(row.findall("intent-filter")), 0)


if __name__ == "__main__":
    unittest.main()
