#!/usr/bin/env python3
"""Exercise actual P4 filter, adapter, draw and clear callbacks with disposable peers."""
from pathlib import Path
import subprocess
import sys
import tempfile

ROOT = Path(__file__).resolve().parents[2]


def method(source, signature):
    start = source.index("    " + signature)
    return source[start:source.index("\n    }", start) + 6]


def main(native):
    model = (native / "AlphabeticalAppsList.java").read_text()
    search = (native / "search/AppsSearchContainerLayout.java").read_text()
    ime = (native / "search/AllAppsSearchBarController.java").read_text()
    recycler = (native / "AllAppsRecyclerView.java").read_text()
    decoration = (ROOT / "app/src/main/java/com/android/launcher3/allapps/DrawerGridSectionDecoration.java").read_text()
    refill = method(model, "private void refillAdapterItems()")
    case = Path(__file__).with_name("DrawerSearchPresentationProbe.java.in").read_text()
    seams = {
        "$MODEL": "\n".join(method(model, marker) for marker in (
            "public boolean hasFilter()", "public boolean hasNoFilteredResults()", "public boolean setOrderedFilter(",
            "public boolean isAppDiscoveryRunning()", "private List<AppInfo> getFiltersAppInfos()")),
        "$EMPTY_RULE": method(model, "boolean shouldShowEmptySearch()") if "boolean shouldShowEmptySearch()" in model else "",
        "$REFILL": refill[refill.index("        int appsInSection ="):refill.rindex("\n    }")],
        "$DRAW": method(decoration, "public void onDrawOver(")
            .replace("AlphabeticalAppsList.AdapterItem", "AdapterItem"),
        "$SEARCH": "\n".join(method(search, marker) for marker in (
            "public void onSearchResult(", "public void clearSearchResult()", "private void notifyResultChanged()")),
        "$IME": method(ime, "public boolean onEditorAction("),
        "$RESULTS_CHANGED": method(recycler, "public void onSearchResultsChanged()"),
    }
    for key, text in seams.items():
        assert case.count(key) == 1, key
        case = case.replace(key, text)
    with tempfile.TemporaryDirectory(prefix="mimikko-p4-result-") as work:
        source = Path(work) / "DrawerSearchPresentationProbe.java"
        source.write_text(case)
        subprocess.run(["java", str(source)], check=True, timeout=45)


if __name__ == "__main__":
    main(Path(sys.argv[1]))
