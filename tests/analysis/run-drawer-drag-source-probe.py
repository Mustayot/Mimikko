"""Execute the pinned drawer and DragController entry/terminal methods with host doubles."""
import argparse
from pathlib import Path
import subprocess
from tempfile import TemporaryDirectory


def method(source, signature):
    start = source.index("    " + signature)
    end = source.index("\n    }", start)
    return source[start:end + 6]


def run(root, group):
    drawer = (root / "allapps/AllAppsContainerView.java").read_text()
    app_info = (root / "AppInfo.java").read_text()
    adapter = (root / "allapps/AllAppsGridAdapter.java").read_text()
    drag = (root / "dragndrop/DragController.java").read_text()
    workspace = (root / "Workspace.java").read_text()
    popup = (root / "popup/PopupContainerWithArrow.java").read_text()
    popup_opening = method(workspace, "public DragView beginDragShared(View child, DragSource source, ItemInfo dragObject,")
    popup_start = popup_opening.index("        if (child instanceof BubbleTextView && !dragOptions.isAccessibleDrag)")
    popup_end = popup_opening.index("\n\n        DragView dv", popup_start)
    popup_methods = [method(popup, "public DragOptions.PreDragCondition createPreDragCondition()"),
                     method(popup, "protected void closeComplete()"),
                     method(popup, "public void onDragStart(DropTarget.DragObject dragObject, DragOptions options)"),
                     method(popup, "public void onDragEnd()")]
    for signature in ("private boolean ownsOriginalIcon()", "private void setOriginalIconVisibility(int visibility)",
                      "private void restoreOriginalIcon()", "private void retireDrawerIcon()"):
        if signature in popup:
            popup_methods.append(method(popup, signature))
    bind = method(adapter, "public void onBindViewHolder(ViewHolder holder, int position)")
    start = bind.index("                AppInfo info")
    icon_bind = bind[start:bind.index("                break;", start)]
    offer = method(drawer, "public boolean onLongClick(final View v)")
    inner = ""
    if "private final class DrawerDragOrigin" in drawer:
        start = drawer.index("    private final class DrawerDragOrigin")
        inner = drawer[start:drawer.index("\n    }", start) + 6]
        inner += method(drawer, "void onDrawerIconWillBind(View icon)")
        inner = "    private DrawerDragOrigin mDrawerDragOrigin;\n" + inner
        if "getDrawerPopupOwner(" in drawer:
            inner += method(drawer, "public PopupContainerWithArrow.DrawerIconOwner getDrawerPopupOwner(")
            inner = "    private DrawerDragOrigin mDrawerPopupOrigin;\n" + inner
    start = drawer.index("    private java.lang.ref.WeakReference<DropTarget.DragObject> mExplicitDrawerCopyDrag")
    end = drawer.index("    private boolean mExplicitDrawerCopyConsumed;", start) + len("    private boolean mExplicitDrawerCopyConsumed;")
    inner = drawer[start:end] + "\n" + inner
    inner += "\n".join(method(drawer, signature) for signature in (
        "public boolean isExplicitDrawerCopy(DropTarget.DragObject drag)",
        "public boolean ownsExplicitDrawerCopy(DropTarget.DragObject drag)",
        "private boolean matchesExplicitDrawerCopyShortcut(",
        "public boolean rememberExplicitDrawerCopyShortcut(",
        "public void rejectExplicitDrawerCopy(DropTarget.DragObject drag)",
        "public boolean consumeExplicitDrawerCopy(DropTarget.DragObject drag,"))
    inner = inner.replace("com.android.launcher3.ShortcutInfo", "ShortcutInfo")
    inner = inner.replace("com.android.launcher3.LauncherSettings", "LauncherSettings")
    p = Path(__file__).with_name("DrawerDragSourceProbe.java.in")
    code = p.read_text().replace("$LONG", offer).replace("$OWNER", inner).replace("$BIND", icon_bind)
    code = code.replace("$APP_COPY", method(app_info, "public ShortcutInfo makeShortcut()"))
    code = code.replace("$POPUP_PATH", popup_opening[popup_start:popup_end])
    code = code.replace("$POPUP_METHODS", "\n".join(popup_methods))
    code = code.replace("$POPUP_REVOKE", "this::retireDrawerIcon"
                        if "private void retireDrawerIcon()" in popup else "this::closeComplete")
    code = code.replace("$START", method(drag, "private void callOnDragStart()")
                        + "\n" + method(drag, "public boolean ownsDrawerCopyDrag(DropTarget.DragObject drag)"))
    code = code.replace("$END", method(drag, "private void callOnDragEnd()"))
    code = code.replace("$WORKSPACE", method(workspace,
                        "public void beginDragShared(View child, DragSource source, DragOptions options)"))
    with TemporaryDirectory(prefix="mimikko-drawer-origin-") as folder:
        file = Path(folder, "DrawerDragSourceProbe.java")
        file.write_text(code)
        subprocess.run(["java", str(file), group], check=True)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("launcher_src", type=Path, help="applied src/com/android/launcher3 root")
    parser.add_argument("--group", choices=("all", "popup-finish", "popup-rebind"),
                        default="all")
    args = parser.parse_args()
    run(args.launcher_src, args.group)
