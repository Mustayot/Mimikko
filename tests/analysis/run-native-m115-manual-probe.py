#!/usr/bin/env python3
"""Exercise the maintained native M115 handoff through Framework and model peers."""
from pathlib import Path
import re
import subprocess
import sys
import tempfile

ROOT = Path(__file__).resolve().parents[2]
SOURCE = ROOT / "app/src/main/java/com/android/launcher3"


def method(source, signature):
    start = source.index("    " + signature + " {")
    return source[start:source.index("\n    }", start) + 6]


def body(source, name):
    text = source.read_text()
    return "static " + text[text.index("public final class " + name):]


def expand_fixture(code):
    updates = {
        "    public static void main(String[] args) {": """    public static void main(String[] args) {
        if (args.length > 0) {exerciseManual(); return;}""",
        "        final ClassicShortcutPinActivity owner;": """        final ClassicShortcutPinActivity owner;
        final Launcher launcher=new Launcher(this);
        Intent nav;
        ClipDescription clip;
        boolean rejectVisualDrag;""",
        "        Window getWindow(){return f.window;}": """        Window getWindow(){return f.window;}
        void startActivity(Intent intent){
            f.nav=intent;
            check(intent.component==Launcher.class && Intent.CATEGORY_HOME.equals(intent.category),
                    "navigation only to current Home component");
            check(nativeHomeDragEntry(f.launcher,intent),"private in-process source was not attached by the native Home entry");
        }""",
        """    static final class MotionEvent {
        static final int ACTION_DOWN=0,ACTION_UP=1,ACTION_MOVE=2;
        int getActionMasked(){return 0;}
        int getPointerCount(){return 1;}
        float getX(){return 0;}
        float getY(){return 0;}
    }""": """    static final class MotionEvent {
        static final int ACTION_DOWN=0,ACTION_UP=1,ACTION_MOVE=2;
        int getActionMasked(){return ACTION_DOWN;}
        int getPointerCount(){return 1;}
        float getX(){return 20;}
        float getY(){return 20;}
    }""",
        """        String action=LauncherApps.ACTION_CONFIRM_PIN_SHORTCUT;
        String getAction(){return action;}""": """        static final String ACTION_MAIN="android.intent.action.MAIN", CATEGORY_HOME="android.intent.category.HOME";
        static final int FLAG_ACTIVITY_NEW_TASK=1;
        String action=LauncherApps.ACTION_CONFIRM_PIN_SHORTCUT, category, pkg;
        Class<?> component;
        final Map<String,String> extras=new HashMap<>();
        Intent(){}
        Intent(Context from, Class<?> to){component=to;}
        Intent setAction(String a){action=a;return this;}
        Intent addCategory(String c){category=c;return this;}
        Intent addFlags(int flags){return this;}
        Intent setPackage(String p){pkg=p;return this;}
        Intent putExtra(String name,String value){extras.put(name,value);return this;}
        String getStringExtra(String name){return extras.get(name);}
        String getPackage(){return pkg;}
        String getAction(){return action;}""",
        "        boolean isPackageEnabled(String name,UserHandle user){return enabled;}": """        boolean isPackageEnabled(String name,UserHandle user){return enabled;}
        boolean hasShortcutHostPermission(){return true;}""",
        "        final View root=new View(null);": "        final View root=new View((View)null);",
        "        static final int GONE=8;": "        static final int GONE=8, DRAG_FLAG_GLOBAL=256;",
        "    static class View {": "    static class View implements ViewParent {",
        "        View(View root){this.root=root;}": """        View(View root){this.root=root;}
        ViewParent getParent(){return null;}
        int scrollX,scrollY;
        float alpha=1f;
        Matrix matrix=new Matrix();
        int getScrollX(){return scrollX;}
        int getScrollY(){return scrollY;}
        Matrix getMatrix(){return matrix;}
        float getAlpha(){return alpha;}
        View(Context c){this.root=null;}
        void setTag(Object value){tag=value;}
        Object tag;
        int getLeft(){return 0;}
        int getTop(){return 0;}
        static class DragShadowBuilder {
            DragShadowBuilder(View v){}
            public void onDrawShadow(Canvas canvas){}
            public void onProvideShadowMetrics(Point size,Point touch){}
        }
        interface OnDragListener{boolean onDrag(View view,DragEvent event);}
        OnDragListener dragListener;
        void setOnDragListener(OnDragListener v){dragListener=v;}""",
        """        void setOnTouchListener(java.util.function.BiPredicate<View,MotionEvent> callback){}
        void setOnLongClickListener(java.util.function.Predicate<View> callback){}""": """        java.util.function.BiPredicate<View,MotionEvent> touches;
        java.util.function.Predicate<View> holdCallback;
        void setOnTouchListener(java.util.function.BiPredicate<View,MotionEvent> callback){touches=callback;}
        void setOnLongClickListener(java.util.function.Predicate<View> callback){holdCallback=callback;}
        boolean longPress(){return holdCallback!=null && holdCallback.test(this);}
        boolean hold(){if(touches!=null) touches.test(this,new MotionEvent());return longPress();}""",
        "        PinShortcutRequestActivityInfo(PinItemRequest request,BaseActivity activity){exact=request.item;}":
            "        PinShortcutRequestActivityInfo(PinItemRequest request,Context activity){exact=request.item;}",
        "        void ensurePreview(){}": """        void ensurePreview(){}
        WidgetImageView getWidgetView(){return new WidgetImageView();}
        boolean startDragAndDrop(ClipData data,DragShadowBuilder shadow,Object local,int flags){
            check(local==null && flags==DRAG_FLAG_GLOBAL,"platform drag carries no request object");
            if(f.rejectVisualDrag)return false;
            f.clip=data.description;
            return true;
        }
        void cancelDragAndDrop(){f.clip=null;}""",
        "        static LauncherAppState getInstance(BaseActivity a){return new LauncherAppState();}": """        final Context context;
        LauncherAppState(Context context){this.context=context;}
        static LauncherAppState getInstance(BaseActivity a){return new LauncherAppState(a);}
        static InvariantDeviceProfile getIDP(Context a){return ((Launcher)a).profile.inv;}
        Context getContext(){return context;}
        InvariantDeviceProfile getInvariantDeviceProfile(){return context instanceof Launcher ? ((Launcher)context).profile.inv : new InvariantDeviceProfile();}
        Model getModel(){return ((Launcher)context).model;}
""",
        "        LauncherAppState getInvariantDeviceProfile(){return this;}": "",
        "    static class LauncherAppState {": "    static class LauncherAppState {",
        "        final ShortcutInfo exact;\n        ShortcutInfoCompat(ShortcutInfo exact){this.exact=exact;}": """        static final String EXTRA_SHORTCUT_ID="shortcut-key";
        final ShortcutInfo exact;
        ShortcutInfoCompat(ShortcutInfo exact){this.exact=exact;}
        CharSequence getShortLabel(){return exact.label;}""",
    }
    updates.pop("    static class LauncherAppState {")
    # The real Activity also asks the invariant profile to construct a DeviceProfile.
    updates["        Object getDeviceProfile(BaseActivity context){return this;}"] = ""
    for old, new in updates.items():
        if code.count(old) != 1:
            raise ValueError("M115 fixture seam changed: " + old)
        code = code.replace(old, new, 1)
    return code


def main(native):
    workspace = (native / "Workspace.java").read_text()
    cell_layout = (native / "CellLayout.java").read_text()
    # Include the pinned nearest search and its real distance/occupancy calculation. Even
    # the fixed Workspace is tested in the same harness as the prior edge-clamping behavior.
    cell_geometry = "\n".join(method(cell_layout, signature) for signature in (
        "public int getCountX()", "public int getCountY()",
        "public int getCellWidth()", "public int getCellHeight()",
        "public int getUnusedHorizontalSpace()", "private void lazyInitTempRectStack()",
        "private void recycleTempRects(Stack<Rect> used)",
        "void cellToCenterPoint(int cellX, int cellY, int[] result)",
        "void regionToCenterPoint(int cellX, int cellY, int spanX, int spanY, int[] result)",
        "public int[] findNearestArea(int pixelX, int pixelY, int spanX, int spanY, int[] result)",
        "private int[] findNearestArea(int pixelX, int pixelY, int minSpanX, int minSpanY, int spanX,\n"
        "            int spanY, boolean ignoreOccupied, int[] result, int[] resultSpan)",
    ))
    start = workspace.index("   void mapPointFromSelfToChild(View v, float[] xy) {")
    mapping = workspace[start:workspace.index("\n   }", start) + len("\n   }")]
    nearest = method(workspace, "@Thunk int[] findNearestArea(int pixelX, int pixelY,\n"
                     "            int spanX, int spanY, CellLayout layout, int[] recycle)")
    nearest = nearest.replace("@Thunk ", "")

    pin = (native / "dragndrop/PinItemDragListener.java").read_text()
    task = (native / "model/AddWorkspaceItemsTask.java").read_text()
    accept = method(workspace, "public boolean acceptDrop(DragObject d)")
    external = method(workspace, "private void onDropExternal(final int[] touchXY, final CellLayout cellLayout, DragObject d)")
    assert "if (item instanceof ConfirmedShortcutPin" in task and "!((ConfirmedShortcutPin) item).isStillPinned(context)" in task
    assert ": manualCellIfCurrent(app, dataModel, workspaceScreens);" in task
    worker_class = method(task, "private static final class ManualCell")
    worker_ctor = method(task, "public AddWorkspaceItemsTask(ConfirmedShortcutPin pin, "
                         "CompanionTopologyRuntime.Binding owner,\n"
                         "            long screen, int x, int y)")
    provider = (native / "util/Provider.java").read_text()
    provider = "static " + provider[provider.index("public abstract class Provider<"):]
    guard = "        if (ClassicShortcutPinDrag.attach(launcher)) return true;"
    assert guard in method(pin, "public static boolean handleDragRequest(Launcher launcher, Intent intent)")
    manual = Path(__file__).with_name("ManualShortcutPinProbe.java.in").read_text()
    topology = (SOURCE / "CompanionTopologyRuntime.java").read_text()
    binding_start = topology.index("    public static final class Binding {")
    binding_end = topology.index("        public boolean matchesOrder(", binding_start)
    binding = topology[binding_start:binding_end] + "    }"
    owner_check = "public static boolean ownsManualPlacement(Binding model, Binding owner)"
    hotseat = (native / "Hotseat.java").read_text()
    launcher = (native / "Launcher.java").read_text()
    profile = (native / "InvariantDeviceProfile.java").read_text()
    for k, v in {
        "$NATIVE_BINDING": binding,
        "$OWNED_TICKET": method(topology, owner_check) if owner_check in topology else "",
        "$ACCEPT": re.search(r"        if \(d.dragSource instanceof ClassicShortcutPinDrag\).*?;", accept, re.S).group(),
        "$NATIVE_MAP": mapping,
        "$NATIVE_WORKSPACE_NEAREST": nearest,
        "$NATIVE_CELL_LAYOUT": cell_geometry,
        "$EXTERNAL": "\n".join(external.split("\n")[1:5]),
        "$WORKSPACE": "\n".join(method(workspace, signature)
                                for signature in ("private int[] manualShortcutCell(DragObject drag)",
                                                  "private int[] manualShortcutCellFor(DragObject drag, CellLayout page, boolean dropping)",
                                                  "private int[] vacantOrdinaryDropCell(DragObject drag, CellLayout page)",
                                                  "private void dropManualShortcut(DragObject drag)",
                                                  "private void offerManualPinPage(boolean manual, boolean accessible)",
                                                  "List<Long> manualPinPageOrder(CellLayout page)",
                                                  "List<Long> manualPinDurableOrder()",
                                                  "private void removeManualPinPage()",
                                                  "private void onManualPinPageNavigation(int whichPage)")),
        "$LANDING_BIND": "\n".join(method(launcher, signature)
                                for signature in ("private boolean manualPinLandingHomeState()",
                                                  "private void captureManualPinLanding()",
                                                  "private long consumeManualPinLanding(List<Long> ordered, long fallback,\n            CompanionTopologyRuntime.Binding topology)",
                                                  "private void cancelManualPinLanding()",
                                                  "void retireManualPinLandingOnNavigation()")).replace("mWorkspace","workspace"),
        "$NATIVE_PROVIDER": provider,
        "$WORKER": worker_ctor + "\n" + worker_class + "\n" + method(task,
                     "private Pair<Long, int[]> manualCellIfCurrent(LauncherAppState app, BgDataModel dataModel,\n            ArrayList<Long> workspaceScreens)"),
        "$ROUTE": guard,
        "$HOTSEAT_RANK": "\n".join(method(hotseat, signature) for signature in (
            "int getOrderInHotseat(int x, int y)", "int getCellXFromOrder(int rank)", "int getCellYFromOrder(int rank)"
        )),
        "$ALL_APPS_RANK": method(profile, "public int getAllAppsButtonRank()"),
    }.items():
        manual = manual.replace(k, v).replace("(DragObject drag", "(DropTarget.DragObject drag")
    code = "import java.lang.ref.WeakReference;\n"+expand_fixture(Path(__file__).with_name("NativeShortcutPinProbe.java.in").read_text())
    home = (ROOT / "app/src/main/java/org/mimikko/launcher/HomeChoice.java").read_text()
    owner, = re.findall(r"\bpublic static boolean held\((\w+) \w+\)", home)
    code = code.replace("$HOME_ROLE_OWNER", owner)
    info = body(SOURCE / "ConfirmedShortcutPin.java", "ConfirmedShortcutPin")
    info = info.replace("extends ShortcutInfo", "extends WorkspaceShortcutInfo")
    info = info.replace("android.content.pm.ShortcutInfo", "ShortcutInfo")
    code = code.replace("$OWNER", body(SOURCE / "dragndrop/ClassicShortcutPinActivity.java",
                                      "ClassicShortcutPinActivity"))
    code = code[:code.rfind("}")] + manual + "\n" + info + "\n" + body(
            SOURCE / "dragndrop/ClassicShortcutPinDrag.java", "ClassicShortcutPinDrag") + "\n" + body(
            SOURCE / "ShortcutDockDestination.java", "ShortcutDockDestination") + "\n" + body(
            SOURCE / "model/ManualShortcutDockTask.java", "ManualShortcutDockTask").replace(
                "Favorites.", "LauncherSettings.Favorites.") + "\n" + body(
            SOURCE / "WidgetPinDestination.java", "WidgetPinDestination") + "\n" + body(
            SOURCE / "model/ManualNewPageShortcutTask.java", "ManualNewPageShortcutTask") + "\n" + body(
            SOURCE / "ManualPinPageLanding.java", "ManualPinPageLanding") + "\n}\n"
    code = code.replace("    static final class ClassicShortcutPinDrag {",
                        "    static final class UnusedAutomaticDragPeer {", 1)
    code = code[:code.rfind("}")] + """
    static final class ClassicWidgetPinDrag {
        static boolean widgetPinActive;
        static boolean hasActive(){return widgetPinActive;}
    }
    }
    """
    fields = sorted(set(re.findall(r"(?<!android\.)R\.(\w+)\.(\w+)", code)))
    declarations = []
    for kind in sorted({k for k, _ in fields}):
        declarations.append("static class " + kind + " { " + " ".join(
            f"static final int {name}={i};" for i, (key, name) in enumerate(fields, 1)
            if key == kind) + " }")
    with tempfile.TemporaryDirectory(prefix="mimikko-m115-host-") as tmp:
        java = Path(tmp) / "NativeShortcutPinProbe.java"
        java.write_text(code.replace("$R_FIELDS", "\n".join(declarations)))
        subprocess.run(["java", str(java), "manual"], check=True, timeout=45)


if __name__ == "__main__":
    main(Path(sys.argv[1]))
