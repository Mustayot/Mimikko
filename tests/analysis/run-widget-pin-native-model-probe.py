"""Execute actual M115 confirmation, receipt, lazy native queue and model allocator on host peers."""
import argparse
from pathlib import Path
import re
import subprocess
import tempfile

ROOT=Path(__file__).resolve().parents[2]
APP=ROOT / "app/src/main/java/com/android/launcher3"


def method(source, marker):
    start=source.index(marker)
    count=0
    for index in range(source.index("{",start),len(source)):
        count+=(source[index]=="{")-(source[index]=="}")
        if not count:
            return source[start:index+1]
    raise ValueError(marker)


def main():
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument("native",type=Path)
    parser.add_argument("--parent-red",action="store_true",help="negative control against the former pinned native offer")
    args=parser.parse_args()
    root=args.native / "src/com/android/launcher3"
    original=(ROOT / "tests/analysis/WidgetPinAndroidProbe.java.in").read_text()
    extra=(ROOT / "tests/analysis/WidgetPinNativeModelProbe.java.in").read_text()
    model=(root / "model/AddWorkspaceItemsTask.java").read_text()
    receiver=(root / "InstallShortcutReceiver.java").read_text()
    base=(root / "model/BaseModelUpdateTask.java").read_text()
    # The pinned Launcher3 BaseActivity widens Android Activity's callback to public.
    # Compare the exact callback (not just Android's protected superclass signature).
    native_callback=method((root / "BaseActivity.java").read_text(),"public void onActivityResult(")
    peer_callback=method(original[original.index("static class BaseActivity extends Activity"):],
                         "public void onActivityResult(")
    if re.sub(r"\s+","",native_callback)!=re.sub(r"\s+","",peer_callback):
        raise AssertionError("Pinned BaseActivity callback ABI/body drifted from host peer")
    grid=(root / "util/GridOccupancy.java").read_text()
    methods="\n".join(method(model,m) for m in (
        "public void execute(", "private void executeItems(", "private boolean hasModelWidgetId(",
        "private boolean writeConfirmedWidget(", "private Pair<Long, int[]> manualWidgetCellIfCurrent(",
        "protected void updateScreens(",
        "protected Pair<Long, int[]> findSpaceForItem(", "private boolean findNextAvailableIconSpaceInScreen("))
    extra=extra.replace("$ALLOCATOR",methods.replace("com.android.launcher3.util.ComponentKey","ComponentKey"))
    extra=extra.replace("$RUN",method(base,"public final void run("))
    extra=extra.replace("$FLUSH","\n".join(method(receiver,m) for m in ("static void flushInstallQueue(",
                    "public static void enableInstallQueue(", "public static void disableAndFlushInstallQueue(")))
    start=receiver.index("private static class LazyShortcutsProvider")
    extra=extra.replace("$LAZY",method(receiver[start:],"public ArrayList<Pair<ItemInfo, Object>> get("))
    extra=extra.replace("$GRID","static "+grid[grid.index("public class GridOccupancy"):])
    confirmed=(APP / "ConfirmedWidgetPin.java").read_text()
    extra=extra.replace("$CONFIRMED","static "+confirmed[confirmed.index("public final class "):])
    hosted=(APP / "HostedWidgets.java").read_text()
    extra=extra.replace("$RECONCILE",method(hosted,"void reconcile(")+"\n"+method(hosted,"private boolean ownsConfirmedWidgetPin("))
    original=original.replace("static final int ITEM_TYPE_APPWIDGET=4;", "static final int ITEM_TYPE_APPWIDGET=4,CONTAINER_DESKTOP=-100;")
    manual=(APP / "ManualWidgetPinConsent.java").read_text()
    extra=extra.replace("$MANUAL_CONSENT","static "+manual[manual.index("final class ManualWidgetPinConsent"):])
    landing=(APP / "ManualPinPageLanding.java").read_text()
    extra=extra.replace("$LANDING_CLASS","static "+landing[landing.index("public final class ManualPinPageLanding"):])
    route_methods="\n".join(method(hosted,m) for m in ("static boolean handles(", "void result(",
                    "void abandonForCompanionEpoch(", "void abandon(", "static Intent snapshotResult("))
    extra=extra.replace("$HOSTED_ROUTE",route_methods)
    launcher=(root / "Launcher.java").read_text()
    if not args.parent_red:
        # The production UI callbacks must invoke the tested actual helpers on the real bind route.
        assert "captureManualPinLanding();" in method(launcher,"public void startBinding(")
        assert "consumeManualPinLanding(orderedScreenIds, revealScreenId, topology)" in method(launcher,
            "public void bindScreens(ArrayList<Long> orderedScreenIds, long revealScreenId,\n")
        assert "cancelManualPinLanding();" in method(launcher,"public boolean dispatchTouchEvent(")
        landing_bind="\n".join(method(launcher,m) for m in (
            "private boolean manualPinLandingHomeState(", "private void captureManualPinLanding(",
            "private long consumeManualPinLanding(", "private void cancelManualPinLanding(",
            "void retireManualPinLandingOnNavigation("))
        extra=extra.replace("$LANDING_BIND",landing_bind.replace("mWorkspace","workspace"))
    else:
        extra=extra.replace("$LANDING_BIND","void captureManualPinLanding() {} long consumeManualPinLanding(List<Long> o,long f,CompanionTopologyRuntime.Binding b){return f;} void cancelManualPinLanding() {} void retireManualPinLandingOnNavigation() {}")

    route=method(launcher,"private void handleActivityResult(")
    assert "HostedWidgets.handles(requestCode)" in route and "mHostedWidgets.result(mPendingRequestArgs" in route
    assert "requestCode != pendingCode" in route and "mHostedWidgets.abandonForCompanionEpoch(stale)" in route
    # Execute the pinned Launcher pre-handler and its actual widget pending-lock
    # dispatch, rather than bypassing the uninstall/first-run owners in the peer.
    extra=extra.replace("$NATIVE_ACTIVITY_RESULT",method(launcher,"public void onActivityResult("))
    cut=route.index("        // Reset the startActivity waiting flag")
    widget_route=route[:cut]+"        ordinaryResultCount++;\n    }"
    widget_route=re.sub(r"\bHostedWidgets\.", "ReconcileHost.",widget_route.replace("mPendingRequestArgs","pending"))
    extra=extra.replace("$NATIVE_PENDING_RESULT",widget_route)
    uninstall=(APP / "AppUninstallRequest.java").read_text()
    extra=extra.replace("$UNINSTALL_REQUEST","static "+uninstall[uninstall.index("final class AppUninstallRequest"):])
    first_run=(ROOT / "app/src/main/java/org/mimikko/launcher/FirstRun.java").read_text()
    extra=extra.replace("$FIRST_RUN_RESULT",method(first_run,"public boolean onActivityResult("))
    home_choice=(ROOT / "app/src/main/java/org/mimikko/launcher/HomeChoice.java").read_text()
    code=re.search(r"private static final int REQUEST_HOME_CHOICE\s*=\s*[^;]+;",home_choice).group()
    original=original.replace("static class HomeChoice { static boolean held(Context c){return held;} }",
        "static class HomeChoice { static boolean held(Context c){return held;} "+code+" "+method(home_choice,"static boolean handles(")+" }")
    original="import java.lang.ref.WeakReference;\nimport java.util.concurrent.atomic.AtomicInteger;\n"+original
    original=original.replace("static class PendingAddWidgetInfo { int spanX,spanY;PendingAddWidgetInfo(LauncherAppWidgetProviderInfo i){} }",
        "static class PendingAddWidgetInfo extends ItemInfo { final LauncherAppWidgetProviderInfo info; PendingAddWidgetInfo(LauncherAppWidgetProviderInfo i){info=i;itemType=4;user=i.getProfile();} }")
    drag_probe=(ROOT / "tests/analysis/WidgetPinManualDragProbe.java.in").read_text()
    workspace=(root / "Workspace.java").read_text()
    cell=(root / "CellLayout.java").read_text()
    drop=(root / "dragndrop/DragController.java").read_text()
    base_drag=(root / "dragndrop/BaseItemDragListener.java").read_text()
    pin=(root / "dragndrop/PinItemDragListener.java").read_text()
    widget_drag=(APP / "dragndrop/ClassicWidgetPinDrag.java").read_text()
    extra=extra.replace("$NATIVE_OUTLINE",method(cell,"void visualizeManualWidgetDrop("))
    start=method(workspace,"public void onDragStart(")
    extra=extra.replace("$NATIVE_ADD_PAGE",start[start.index("boolean manualWidget ="):start.index("        if (addNewPage)")])
    accept=method(workspace,"public boolean acceptDrop(")
    accept=accept[:accept.index("        // If it's an external drop")]+"        throw new AssertionError(\"ordinary accept fallback\");\n    }"
    hover=method(workspace,"public void onDragOver(")
    hover=hover[:hover.index("        // Handle the drag over")]+"        throw new AssertionError(\"ordinary hover fallback\");\n    }"
    ws="\n".join((method(workspace,"void mapPointFromSelfToChild("),
                     method(workspace,"private WidgetPinDestination manualWidgetDestination("),
                     method(workspace,"private void dropManualWidget("),
                     method(workspace,"public void onDrop("),accept,hover))
    if args.parent_red:
        ws += "\nvoid offerManualPinPage(boolean manual, boolean accessible) {}"
        ws += "\nList<Long> manualPinPageOrder(CellLayout page){return null;}"
        ws += "\nList<Long> manualPinDurableOrder(){return Collections.emptyList();}"
        ws += "\nvoid removeManualPinPage() {} void onManualPinPageNavigation(int whichPage) {}"
    else:
        ws += "\n"+"\n".join(method(workspace,m) for m in (
            "private void offerManualPinPage(", "List<Long> manualPinPageOrder(",
            "List<Long> manualPinDurableOrder(", "private void removeManualPinPage(", "private void onManualPinPageNavigation("))
    extra=extra.replace("$NATIVE_WORKSPACE",ws)
    drag_probe=drag_probe.replace("$NATIVE_DROP",method(drop,"private void drop(DropTarget dropTarget, Runnable flingAnimation)")
        .replace("        final View dropTargetAsView", "        lastAccepted = accepted;\n        final View dropTargetAsView"))
    drag_probe=drag_probe.replace("$NATIVE_CANCEL",method(drop,"void cancelDragFrom("))
    assert "InstallShortcutReceiver.enableInstallQueue(InstallShortcutReceiver.FLAG_DRAG_AND_DROP)" in start
    assert "InstallShortcutReceiver.disableAndFlushInstallQueue(" in method(workspace,"public void onDragEnd(")
    drag_probe=drag_probe.replace("$NATIVE_HOME_ROUTE",method(pin,"public static boolean handleDragRequest("))
    drag_probe=drag_probe.replace("$VISUAL_CENTER",method((root / "DropTarget.java").read_text(),"public final float[] getVisualCenter("))
    drag_probe=drag_probe.replace("$BASE_DRAG","static "+base_drag[base_drag.index("public abstract class BaseItemDragListener"):])
    drag_probe=drag_probe.replace("$WIDGET_DRAG","static "+widget_drag[widget_drag.index("public final class ClassicWidgetPinDrag"):])
    extra=extra.replace("$MANUAL_DRAG_PROBE",drag_probe)
    # The shared automatic-only probe substitutes no global drag. The native
    # journey above replaces that seam with the actual two transferred owners.
    original=original.replace(method(original,"static final class ClassicWidgetPinDrag"),"")
    original=original.replace("final String action; PinItemRequest token;", "String action; PinItemRequest token; ComponentName component; String category; Class<?> activityClass;")
    original=original.replace("Intent(String action){this.action=action;}", """
        static final String ACTION_MAIN="android.intent.action.MAIN",CATEGORY_HOME="android.intent.category.HOME";
        static final int FLAG_ACTIVITY_NEW_TASK=1;
        Intent(){} Intent(String action){this.action=action;} Intent(Context from,Class<?> to){activityClass=to;}
        Intent setAction(String v){action=v;return this;}Intent addCategory(String v){category=v;return this;}
        Intent addFlags(int flags){return this;}Parcelable getParcelableExtra(String k){return null;}
        Intent setComponent(ComponentName c){component=c;return this;} ComponentName getComponent(){return component;}
        void removeExtra(String key){extras.remove(key);}
        """)
    original=original.replace("action=i.action;token=i.token;","action=i.action;token=i.token;component=i.component;category=i.category;activityClass=i.activityClass;")
    original=original.replace("static class Looper { static Looper myLooper(){return new Looper();}}",
        "static class Looper { static final Looper MAIN_LOOP=new Looper(); static Looper getMainLooper(){return MAIN_LOOP;} static Looper myLooper(){return new Looper();}}")
    original=original.replace("static class Handler { Handler(Looper l){check(l==LauncherModel.looper,\"wrong cleanup worker\");} boolean post(Runnable r){WORK.add(r);return true;} }",
        """static class Handler {
            final Looper looper;
            Handler(Looper l){looper=l;check(l==LauncherModel.looper||l==Looper.MAIN_LOOP,"incorrect native looper");}
            boolean post(Runnable r){(looper==Looper.MAIN_LOOP?MAIN:WORK).add(r);return true;}
            boolean postDelayed(Runnable r,long delay){check(looper==Looper.MAIN_LOOP&&delay==5000L,"wrong drag timeout");TIMEOUTS.add(r);return true;}
        }""")
    original=original.replace("static final int GONE=8;", """static final int GONE=8,DRAG_FLAG_GLOBAL=256;
        View(){} View(Context c){}
        Object tag;void setTag(Object t){tag=t;}void setAlpha(float opacity){}
        int getLeft(){return 0;}int getTop(){return 0;}
        interface OnDragListener{boolean onDrag(View view,DragEvent event);}
        OnDragListener dragListener;void setOnDragListener(OnDragListener l){dragListener=l;}
        static class DragShadowBuilder{
            DragShadowBuilder(View v){}
            public void onDrawShadow(Canvas c){}public void onProvideShadowMetrics(Point size,Point touch){}
        }""")
    original=original.replace("PackageManager getPackageManager(){return PM;}","PackageManager getPackageManager(){return PM;} Resources getResources(){return new Resources();}")
    original=original.replace("static class string {static final int widget_not_added=6;}", "static class string {static final int widget_not_added=6;} static class color {static final int delete_target_hover_tint=7;}")
    original=original.replace("        void startActivityForResult(Intent i,int code){", """        void startActivity(Intent intent){
            if(rejectNavigation)throw new IllegalStateException();
            homeNavigation=intent;
            check(intent.activityClass==Launcher.class&&Intent.ACTION_MAIN.equals(intent.action)
                    &&Intent.CATEGORY_HOME.equals(intent.category)&&intent.extras.isEmpty(),"public Home navigation carried pin authority");
            check(PinItemDragListener.handleDragRequest(dragHome,intent),"native Home entry did not attach private widget owner");
        }
        void startActivityForResult(Intent i,int code){""")
    original=original.replace("        void ensurePreview(){}", """        void ensurePreview(){}
        WidgetImageView getWidgetView(){return new WidgetImageView();}
        boolean startDragAndDrop(ClipData clip,DragShadowBuilder shadow,Object local,int flags){
            check(local==null&&flags==DRAG_FLAG_GLOBAL&&clip.item.value.isEmpty(),"global drag exposed pin authority");
            if(rejectGlobal)return false;
            globalClip=clip.description;
            check(dragListener.onDrag(this,new DragEvent(DragEvent.ACTION_DRAG_STARTED,globalClip,24,25)),
                    "source rejected its own native MIME");
            return true;
        }
        void cancelDragAndDrop(){globalClip=null;}
        """)
    original=original.replace("    static class InstallShortcutReceiver { static void flushInstallQueue(Context c) {} }","")
    original=original.replace("static class LauncherModel { static Looper looper=new Looper(); static Looper getWorkerLooper(){return looper;}}",
        """static class LauncherModel {
            static Looper looper=new Looper();static Looper getWorkerLooper(){return looper;}
            boolean isModelLoaded(){return loaded;}
            boolean isCurrentCallbacks(Launcher h){return h.current;}
            Object getCallback(){return new Object();}
            void addAndBindAddedWorkspaceItems(Provider<List<Pair<ItemInfo,Object>>> p){
                TASKS.add(()->new AddWorkspaceItemsTask(p).run());
            }
            static ArrayList<Long> loadWorkspaceScreensDb(Context c){return new ArrayList<>(SCREENS);}
            static void updateWorkspaceScreenOrderWithNewScreens(Context c,List<Long> all,List<Long> added){
                if(failRank)throw new IllegalStateException();
                SCREENS.clear();SCREENS.addAll(all);
            }
            static void pruneWorkspaceScreens(Context c,List<Long> ids){SCREENS.removeAll(ids);}
            void forceReload(){if(observeLanding&&dragHome!=null)UI.add(dragHome::beginNativeReload);}
        }""")
    original=original.replace("static LauncherAppState getInstance(Context c){return new LauncherAppState();}",
        "Context getContext(){return CTX;} LauncherModel getModel(){return new LauncherModel();} "
        "static LauncherAppState getInstance(Context c){return new LauncherAppState();}")
    original=original.replace('check(uri==Favorites.CONTENT_URI && args.length==2 && args[0].equals("4"),"cleanup query scope");',
        'check(uri==Favorites.CONTENT_URI && (args.length==1||args.length==2) && args[0].equals("4"),"cleanup query scope");')
    original=original.replace('return new Cursor(SAVED.contains(Integer.parseInt(args[1])));',
        'return args.length==1?new Cursor(SAVED):new Cursor(SAVED.contains(Integer.parseInt(args[1])));')
    original=original.replace('boolean exists;Cursor(boolean e){exists=e;}',
        'boolean exists; Iterator<Integer> values=Collections.emptyIterator(); int current; Cursor(boolean e){exists=e;} '
        'Cursor(Set<Integer> ids){values=new ArrayList<>(ids).iterator();} '
        'boolean moveToNext(){if(!values.hasNext())return false;current=values.next();return true;} '
        'int getInt(int column){return current;}')
    original=original.replace("    public static void main(String[] args){",extra+"\n    public static void main(String[] args){")
    original=original.replace('System.out.println("Widget pin Android host controls: "+controls);','modelJourney();')
    for mark,path in (("DESTINATION","WidgetPinDestination.java"),("CORE","WidgetPinOwnership.java"),("STORE","WidgetPinReceiptStore.java"),
                      ("DROP","WidgetDrop.java"),("CONTROLLER","WidgetPinRequestController.java"),
                      ("ACTIVITY","dragndrop/ClassicWidgetPinActivity.java")):
        source=(APP / path).read_text()
        start=re.search(r"(?m)^(?:public )?final class ",source).start()
        original=original.replace("$"+mark,"static "+source[start:])
    with tempfile.TemporaryDirectory() as folder:
        f=Path(folder) / "WidgetPinAndroidProbe.java"
        f.write_text(original,encoding="utf-8")
        subprocess.run(["java",str(f)],check=True,timeout=45)


if __name__=="__main__":
    main()
