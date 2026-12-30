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
    root=parser.parse_args().native / "src/com/android/launcher3"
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
    extra=extra.replace("$FLUSH",method(receiver,"static void flushInstallQueue("))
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
    route_methods="\n".join(method(hosted,m) for m in ("static boolean handles(", "void result(",
                    "void abandonForCompanionEpoch(", "void abandon("))
    extra=extra.replace("$HOSTED_ROUTE",route_methods)
    launcher=(root / "Launcher.java").read_text()
    route=method(launcher,"private void handleActivityResult(")
    assert "HostedWidgets.handles(requestCode)" in route and "mHostedWidgets.result(mPendingRequestArgs" in route
    assert "requestCode != pendingCode" in route and "mHostedWidgets.abandonForCompanionEpoch(stale)" in route
    original=original.replace("static class PendingAddWidgetInfo { int spanX,spanY;PendingAddWidgetInfo(LauncherAppWidgetProviderInfo i){} }",
        "static class PendingAddWidgetInfo extends ItemInfo { PendingAddWidgetInfo(LauncherAppWidgetProviderInfo i){itemType=4;user=i.getProfile();} }")
    original=original.replace("final String action; PinItemRequest token;", "String action; PinItemRequest token; ComponentName component;")
    original=original.replace("Intent(String action){this.action=action;}", "Intent(){} Intent(String action){this.action=action;} Intent setComponent(ComponentName c){component=c;return this;} ComponentName getComponent(){return component;}")
    original=original.replace("action=i.action;token=i.token;","action=i.action;token=i.token;component=i.component;")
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
            void forceReload(){}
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
