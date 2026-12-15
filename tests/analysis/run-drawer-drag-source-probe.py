"""Execute the pinned drawer and DragController entry/terminal methods with host doubles."""
import argparse
from pathlib import Path
import subprocess
from tempfile import TemporaryDirectory


def method(source, signature):
    start = source.index("    " + signature)
    end = source.index("\n    }", start)
    return source[start:end + 6]


def run(root):
    drawer = (root / "allapps/AllAppsContainerView.java").read_text()
    adapter = (root / "allapps/AllAppsGridAdapter.java").read_text()
    drag = (root / "dragndrop/DragController.java").read_text()
    workspace = (root / "Workspace.java").read_text()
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
    p = Path(__file__).with_name("DrawerDragSourceProbe.java.in")
    code = p.read_text().replace("$LONG", offer).replace("$OWNER", inner).replace("$BIND", icon_bind)
    code = code.replace("$START", method(drag, "private void callOnDragStart()"))
    code = code.replace("$END", method(drag, "private void callOnDragEnd()"))
    code = code.replace("$WORKSPACE", method(workspace,
                        "public void beginDragShared(View child, DragSource source, DragOptions options)"))
    with TemporaryDirectory(prefix="mimikko-drawer-origin-") as folder:
        file = Path(folder, "DrawerDragSourceProbe.java")
        file.write_text(code)
        subprocess.run(["java", str(file)], check=True)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("launcher_src", type=Path, help="applied src/com/android/launcher3 root")
    run(parser.parse_args().launcher_src)
