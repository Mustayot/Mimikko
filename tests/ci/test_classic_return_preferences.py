"""Run the production random notice preference reader without an Android View or resource table."""
from pathlib import Path
import shutil
import subprocess
import tempfile
import unittest

ROOT = Path(__file__).resolve().parents[2]
SOURCE = ROOT / "app/src/main/java/org/mimikko/launcher/companion/CompanionRandomNotices.java"

PREFS = """
package android.content;
public interface SharedPreferences {
    boolean getBoolean(String key, boolean fallback);
    int getInt(String key, int fallback);
}
"""

PROBE = """
package org.mimikko.launcher.companion;
import android.content.SharedPreferences;
public final class NoticeFlagsProbe implements SharedPreferences {
    Boolean enabled;
    Integer flags;
    boolean corrupt;
    int reads;
    public boolean getBoolean(String key, boolean fallback) {
        if (!"key_servant_random_notice".equals(key) || !fallback) throw new AssertionError(key);
        reads++;
        if (corrupt) throw new ClassCastException();
        return enabled == null ? fallback : enabled;
    }
    public int getInt(String key, int fallback) {
        if (!"key_servant_random_notice_flag".equals(key) || fallback != 59) throw new AssertionError(key);
        reads++;
        return flags == null ? fallback : flags;
    }
    public static void main(String[] args) {
        NoticeFlagsProbe prefs = new NoticeFlagsProbe();
        if (CompanionRandomNotices.effectiveFlags(prefs) != 59 || prefs.reads != 2)
            throw new AssertionError("legacy default");
        prefs.enabled = false;
        prefs.flags = 132; // Unknown bits are not changed by the editor-free path.
        if (CompanionRandomNotices.effectiveFlags(prefs) != 0 || prefs.reads != 3)
            throw new AssertionError("disabled preferences opened bit mask");
        prefs.enabled = true;
        if (CompanionRandomNotices.effectiveFlags(prefs) != 132 || prefs.reads != 5)
            throw new AssertionError("enabled lost exact stored flags");
        prefs.corrupt = true;
        try {
            CompanionRandomNotices.effectiveFlags(prefs);
            throw new AssertionError("malformed preferences escaped ClassicReturnInput's error gate");
        } catch (ClassCastException expected) {
            if (prefs.reads != 6) throw new AssertionError("malformed fallback read again");
        }
    }
}
"""


@unittest.skipUnless(shutil.which("java"), "JDK required")
class ClassicReturnPreferencesTest(unittest.TestCase):
    def test_existing_defaults_gate_mask_and_leave_bad_data_to_owner(self):
        with tempfile.TemporaryDirectory() as temp:
            path = Path(temp)
            prefs, probe = path / "SharedPreferences.java", path / "NoticeFlagsProbe.java"
            prefs.write_text(PREFS, encoding="utf-8")
            probe.write_text(PROBE, encoding="utf-8")
            compiled = subprocess.run(
                ["java", "-m", "jdk.compiler/com.sun.tools.javac.Main", "-source", "8",
                 "-target", "8", "-Xlint:-options", "-d", temp, SOURCE, prefs, probe],
                capture_output=True, text=True)
            self.assertEqual(compiled.returncode, 0, compiled.stderr)
            run = subprocess.run(["java", "-cp", temp, "org.mimikko.launcher.companion.NoticeFlagsProbe"],
                                 capture_output=True, text=True)
            self.assertEqual(run.returncode, 0, run.stderr)
