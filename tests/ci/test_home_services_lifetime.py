"""Check that retiring a role does not retire the native Services owner."""
from pathlib import Path
import re
import shutil
import subprocess
import tempfile
import unittest
import xml.etree.ElementTree as ET

ROOT = Path(__file__).resolve().parents[2]
JAVA = ROOT / "app/src/main/java"
PACKAGE = "com/android/launcher3"
ROLE = "org/mimikko/launcher/companion"
ASSISTANT = "org/mimikko/launcher/assistant"


class HomeServicesLifetimeTest(unittest.TestCase):
    def test_services_survives_role_replacement(self):
        java = shutil.which("java")
        self.assertIsNotNone(java, "JDK required")
        route = (JAVA / ASSISTANT / "MyAssistantRoute.java").read_text()
        switch = re.search(r"    void setWardrobe\(ClassicWardrobeEntry next\) \{.*?\n    \}",
                           route, re.S).group()
        files = {
            PACKAGE + "/HomeServices.java": (JAVA / PACKAGE / "HomeServices.java").read_text(),
            ROLE + "/HomeCompanion.java": """package org.mimikko.launcher.companion;
public final class HomeCompanion implements ClassicWardrobeEntry {
    public boolean retired;
    public void dismissAppearance() { retired = true; }
}""",
            ROLE + "/ClassicWardrobeEntry.java": """package org.mimikko.launcher.companion;
public interface ClassicWardrobeEntry { void dismissAppearance(); }""",
            ASSISTANT + "/ServiceCards.java": """package org.mimikko.launcher.assistant;
import android.view.View;
import org.mimikko.launcher.companion.ClassicWardrobeEntry;
import com.android.launcher3.Launcher;
public final class ServiceCards {
    public static ServiceCards instance;
    public final View page;
    public int refreshes, disposals;
    private ClassicWardrobeEntry wardrobe;
    private boolean disposed;
    public ServiceCards(Launcher owner, View page) { instance = this; this.page = page; }
    public void close() { if (wardrobe != null) wardrobe.dismissAppearance(); }
    public void refreshWeather() { refreshes++; }
    public void dispose() { disposals++; disposed = true; close(); }
""" + switch.replace("    void setWardrobe", "    public void setWardrobe") + "\n}",
            "android/view/View.java": """package android.view;
public class View {
    ViewGroup parent;
    public ViewGroup getParent() { return parent; }
    public void setSaveFromParentEnabled(boolean enabled) {}
    @SuppressWarnings("unchecked") public <T extends View> T findViewById(int id) {
        return (T) (((ViewGroup) this).slots[id]); }
}""",
            "android/view/ViewGroup.java": """package android.view;
public final class ViewGroup extends View {
    final View[] slots = new View[2];
    public void inflateSlots() { slots[0] = new ViewGroup(); slots[1] = new ViewGroup(); }
    public void addView(View v) {
        if (v.parent != null) throw new AssertionError(); v.parent = this;
    }
    public void removeView(View v) {
        if (v.parent != this) throw new AssertionError(); v.parent = null;
    }
}""",
            PACKAGE + "/Launcher.java": """package com.android.launcher3;
import android.view.View;
import android.view.ViewGroup;
public final class Launcher {
    final ViewGroup workspace = new ViewGroup();
    int mountCount;
    String getString(int id) { return "Services"; }
    Inflater getLayoutInflater() { return new Inflater(); }
    void addToCustomContentPage(View v, Object unused, String title) {
        mountCount++; workspace.addView(v);
    }
    static final class Inflater {
        View inflate(int id, ViewGroup parent, boolean attach) {
            if (attach) throw new AssertionError();
            if (id != R.layout.home_services) return new View();
            ViewGroup services = new ViewGroup();
            services.inflateSlots();
            return services;
        }
    }
}""",
            PACKAGE + "/R.java": """package com.android.launcher3;
final class R {
    static final class id { static final int service_role_settings = 0, service_role_fixture = 1; }
    static final class layout {
        static final int home_services = 1, companion_settings = 2, companion_fixture_controls = 3;
    }
    static final class string { static final int service_title = 1; }
}""",
            PACKAGE + "/HomeServicesProbe.java": """package com.android.launcher3;
import org.mimikko.launcher.assistant.ServiceCards;
import org.mimikko.launcher.companion.HomeCompanion;
public final class HomeServicesProbe {
    private static void require(boolean result) { if (!result) throw new AssertionError(); }
    private static void reject(Runnable action) {
        try { action.run(); throw new AssertionError("stale role accepted"); }
        catch (IllegalStateException expected) {}
    }
    public static void main(String[] args) {
        Launcher launcher = new Launcher();
        HomeServices root = new HomeServices(launcher, launcher.workspace);
        ServiceCards cards = ServiceCards.instance;
        require(launcher.mountCount == 1 && cards.page.getParent() == launcher.workspace);
        root.refreshWeather();
        require(cards.refreshes == 1);
        HomeServices.Controls pending = root.prepareRoleControls();
        root.clearRole();
        reject(() -> root.attachRole(pending, new HomeCompanion()));
        HomeServices.Controls controls = root.prepareRoleControls();
        HomeCompanion first = new HomeCompanion();
        root.attachRole(controls, first);
        require(controls.settings.getParent() != null && controls.fixtures.getParent() != null);
        root.clearRole();
        require(first.retired && controls.settings.getParent() == null && controls.fixtures.getParent() == null);
        require(cards.disposals == 0 && cards.page.getParent() == launcher.workspace);
        root.refreshWeather();
        require(cards.refreshes == 2);
        HomeServices.Controls fresh = root.prepareRoleControls();
        HomeCompanion second = new HomeCompanion();
        reject(() -> root.attachRole(controls, first));
        root.attachRole(fresh, second);
        require(!second.retired && fresh.settings != controls.settings && fresh.fixtures != controls.fixtures);
        require(cards.disposals == 0 && launcher.mountCount == 1);
        root.dispose();
        require(second.retired && cards.disposals == 1);
        root.dispose();
        reject(root::prepareRoleControls);
        root.refreshWeather();
        require(cards.disposals == 1 && cards.refreshes == 2);
    }
}""",
        }
        with tempfile.TemporaryDirectory(prefix="home-services-life-") as tmp:
            work = Path(tmp)
            for filename, source in files.items():
                p = work / filename
                p.parent.mkdir(parents=True, exist_ok=True)
                p.write_text(source)
            subprocess.run([java, "-m", "jdk.compiler/com.sun.tools.javac.Main",
                            "-source", "8", "-target", "8", "-Xlint:all,-options", "-Werror",
                            "-d", "classes", *(str(p) for p in work.rglob("*.java"))],
                           cwd=work, check=True, timeout=30)
            subprocess.run([java, "-cp", "classes", "com.android.launcher3.HomeServicesProbe"],
                           cwd=work, check=True, timeout=10)

    def test_resource_slots_and_role_controls_are_distinct(self):
        layouts = ROOT / "app/src/main/res/layout"
        attr = "{http://schemas.android.com/apk/res/android}id"
        services = {n.get(attr) for n in ET.parse(layouts / "home_services.xml").iter()}
        role = {n.get(attr) for n in ET.parse(layouts / "companion_fixture_controls.xml").iter()}
        self.assertIn("@+id/service_role_settings", services)
        self.assertIn("@+id/service_role_fixture", services)
        self.assertIn("@+id/service_grid", services)
        self.assertIn("@+id/bird_return", role)
        self.assertNotIn("@+id/bird_return", services)
        self.assertNotIn("@+id/service_grid", role)
