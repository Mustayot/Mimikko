#!/usr/bin/env python3
"""Run P9 greeting policy and exact heading ownership methods with local host doubles."""
import argparse
import hashlib
import json
from pathlib import Path
import subprocess
import tempfile
import xml.etree.ElementTree as ET

ASSISTANT = Path("app/src/main/java/org/mimikko/launcher/assistant")
ARCHIVE = "archived/decoded/res/raw/d.json"
SHA = "42970050c22cec3298b255f725076271fe74824df146a5471c187a716a59c589"


def extract(text, method):
    start = text.index("    " + method + " {")
    return text[start:text.index("\n    }", start) + len("\n    }")]


def run():
    parser = argparse.ArgumentParser(description=__doc__)
    source = parser.add_mutually_exclusive_group()
    source.add_argument("--original", action="store_true", help="require locally readable frozen Git blob")
    source.add_argument("--original-file", type=Path, help="same verified original bytes in an isolated checkout")
    args = parser.parse_args()
    here = Path(__file__).parent
    layout = ET.parse("app/src/main/res/layout/service_user.xml").getroot()
    android = "{http://schemas.android.com/apk/res/android}"
    head = layout[0]
    assert head.attrib[android + "id"] == "@+id/service_heading" and head.attrib[android + "layout_height"] == "77dp"
    assert head[0].attrib[android + "id"] == "@+id/service_date_panel"
    assert head[1].attrib[android + "id"] == "@+id/service_welcome_panel"
    assert head.tag == "org.mimikko.launcher.assistant.ServiceHeadingPager"
    assert head.attrib[android + "saveEnabled"] == "false"
    assert all(face.attrib.get(android + "visibility", "visible") == "visible" for face in head)
    assert [v.tag for v in head[0]] == ["TextClock", "TextClock"]
    assert all(item.attrib[android + "id"] in ("@+id/service_date", "@+id/service_day") for item in head[0])
    assert all("@+id/service_" + id in {v.attrib.get(android + "id") for v in layout[1].iter()}
               for id in ("login", "settings", "mine", "store", "sign", "skin"))
    gradle = Path("app/local-layout-art.gradle").read_text()
    optional = gradle.rsplit("if (classic) {", 1)[1]
    assert ARCHIVE in optional and SHA in optional and "p9_original" in optional
    product = (ASSISTANT / "ServicePage.java").read_text()
    assert "new ServiceHeading(panel.findViewById(R.id.service_heading), headingVisit)" in product
    assert "new ServiceHeading.Visit(controls,\n                () -> editorOwnerReady() && !launcher.isWorkspaceLocked())" in product
    assert "headingVisit.dispose();" in product
    actual = (ASSISTANT / "ServiceHeading.java").read_text()
    methods = [
        "private boolean ready()", "private void inspectVisibility()", "private void tap()",
        "private void onClock()", "private void expire()", "private void leave()",
        "private void render(boolean animate)", "private void refreshGreeting()", "private void resampleHour()",
        "private void showPanels(boolean welcome, boolean animate)",
        "private void manualPage(boolean welcome)",
        "@Override public void onViewAttachedToWindow(View view)",
        "@Override public void onViewDetachedFromWindow(View view)",
    ]
    methods.extend(method for method in ("private void retirePresentation()", "private boolean drawFrame()",
                                  "private boolean ownsWindow()",
                                  "private void retireInvisible()",
                                  "private void onWindowFocusChanged(boolean focused)")
                   if "    " + method + " {" in actual)
    methods.append("private void refreshVisit()")
    content = "\n\n".join(extract(actual, method) for method in methods)
    content = content.replace("@Override public void onView", "public void onView")
    # Count presentation calls using the existing assertions while running the actual animator body.
    content = content.replace("void showPanels(boolean welcome, boolean animate) {",
                              "void showPanels(boolean welcome, boolean animate) {\n"
                              "        rendered++; if (!welcome && !animate) resetDate++;")
    frame = next(line for line in actual.splitlines()
                 if "ViewTreeObserver.OnPreDrawListener frame =" in line)
    focus = next(line for line in actual.splitlines()
                 if "ViewTreeObserver.OnWindowFocusChangeListener focus =" in line)
    visit = extract(actual, "static final class Visit implements View.OnAttachStateChangeListener")
    pager = (ASSISTANT / "ServiceHeadingPager.java").read_text()
    pager = pager[pager.index("public final class ServiceHeadingPager"):].replace(
        "public final class ServiceHeadingPager", "static final class ServiceHeadingPager", 1)
    with tempfile.TemporaryDirectory(prefix="mimikko-p9-heading-") as tmp:
        folder = Path(tmp)
        state = folder / "ServiceGreetingProbe.java"
        owner = folder / "ServiceGreetingOwnerProbe.java"
        state.write_text((here / "ServiceGreetingProbe.java.in").read_text())
        owner.write_text((here / "ServiceGreetingOwnerProbe.java.in").read_text().replace(
            "$METHODS", content).replace("$FRAME", frame).replace("$FOCUS", focus)
            .replace("$VISIT", visit).replace("$PAGER", pager))
        subprocess.run(["java", "-m", "jdk.compiler/com.sun.tools.javac.Main", "-d", tmp,
                        str(ASSISTANT / "WelcomeTime.java"), str(ASSISTANT / "ServiceGreetingPolicy.java"),
                        str(state), str(owner)], check=True)
        command = ["java", "-cp", tmp, "org.mimikko.launcher.assistant.ServiceGreetingProbe"]
        if args.original or args.original_file:
            raw = (args.original_file.read_bytes() if args.original_file
                   else subprocess.check_output(["git", "--no-lazy-fetch", "show", "HEAD:" + ARCHIVE]))
            assert len(raw) == 3226 and hashlib.sha256(raw).hexdigest() == SHA
            rows = json.loads(raw)
            assert [len(r["content"]) for r in rows] == [7, 4, 5, 3, 6, 6, 6]
            ranges = folder / "source-periods"
            ranges.write_text("".join(f"{r['type']} {r['startTime']} {r['endTime']}\n" for r in rows))
            command.append(str(ranges))
        subprocess.run(command, check=True)
        subprocess.run(["java", "-cp", tmp, "org.mimikko.launcher.assistant.ServiceGreetingOwnerProbe"], check=True)
    print("P9 heading structure, native date clocks, adjacent routes and isolated asset rule PASS")


if __name__ == "__main__":
    run()
