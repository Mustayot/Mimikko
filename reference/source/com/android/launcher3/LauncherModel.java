package com.android.launcher3;

import android.content.BroadcastReceiver;
import android.content.ContentProviderOperation;
import android.content.ContentResolver;
import android.content.ContentValues;
import android.content.Context;
import android.content.Intent;
import android.net.Uri;
import android.os.Handler;
import android.os.HandlerThread;
import android.os.Looper;
import android.os.Process;
import android.os.UserHandle;
import android.support.annotation.AnyThread;
import android.support.annotation.NonNull;
import android.support.annotation.Nullable;
import android.support.annotation.WorkerThread;
import android.text.TextUtils;
import android.util.Pair;
import com.android.launcher3.ae;
import com.android.launcher3.al;
import com.android.launcher3.compat.i;
import com.android.launcher3.compat.m;
import com.android.launcher3.graphics.LauncherIcons;
import com.liulishuo.filedownloader.model.FileDownloadModel;
import com.mimikko.mimikkoui.launcher3.customization.MimikkoLauncher;
import com.umeng.socialize.net.dplus.CommonNetImpl;
import def.bfl;
import def.bgl;
import def.bhp;
import def.bjm;
import def.hh;
import java.io.FileDescriptor;
import java.io.PrintWriter;
import java.lang.ref.WeakReference;
import java.util.ArrayList;
import java.util.HashSet;
import java.util.Iterator;
import java.util.List;
import java.util.Set;
import java.util.concurrent.CancellationException;
import java.util.concurrent.Executor;

/* loaded from: classes.dex */
public class LauncherModel extends BroadcastReceiver implements i.a {
    private static final boolean CE = false;
    static final HandlerThread CJ = new HandlerThread("launcher-loader");
    static final Handler CK;
    public static final com.android.launcher3.model.c CO;
    protected static final String TAG = "Launcher.Model";
    protected final ad CG;
    protected com.android.launcher3.model.i CH;
    boolean CI;
    private boolean CL;
    WeakReference<b> CM;
    public final com.android.launcher3.b CN;
    protected final ap CF = new ap();
    final Object mLock = new Object();
    private final Runnable CP = new Runnable() { // from class: com.android.launcher3.LauncherModel.1
        @Override // java.lang.Runnable
        public void run() {
            if (!LauncherModel.this.CL || com.android.launcher3.shortcuts.a.aM(LauncherModel.this.CG.getContext()).so() == LauncherModel.CO.acZ) {
                return;
            }
            LauncherModel.this.la();
        }
    };

    public interface a {
        void execute(b bVar);
    }

    public interface b extends ae.a {
        void a(az azVar);

        void a(bg bgVar);

        void a(com.android.launcher3.util.ah ahVar);

        void a(com.android.launcher3.util.k kVar);

        void a(com.android.launcher3.util.r<com.android.launcher3.util.b, String> rVar);

        void a(ArrayList<bb> arrayList, UserHandle userHandle);

        void a(ArrayList<Long> arrayList, ArrayList<aa> arrayList2, ArrayList<aa> arrayList3);

        void a(HashSet<aa> hashSet);

        void a(List<aa> list, boolean z);

        void aa(int i);

        void b(com.android.launcher3.util.r<com.android.launcher3.model.l, com.android.launcher3.model.p> rVar);

        void b(ArrayList<Long> arrayList);

        void c(com.android.launcher3.util.ah ahVar);

        void d(ArrayList<e> arrayList);

        void e(ArrayList<e> arrayList);

        void f(ArrayList<af> arrayList);

        void g(ArrayList<e> arrayList);

        boolean hasFocus();

        boolean jV();

        int jW();

        void jX();

        void jY();

        void ka();

        void kl();

        void li();
    }

    public interface d extends Runnable {
        void a(ad adVar, LauncherModel launcherModel, com.android.launcher3.model.c cVar, com.android.launcher3.b bVar, Executor executor);
    }

    static {
        CJ.start();
        CK = new Handler(CJ.getLooper());
        CO = new com.android.launcher3.model.c();
    }

    public boolean kX() {
        boolean z;
        synchronized (this.mLock) {
            z = this.CL && this.CH == null;
        }
        return z;
    }

    public LauncherModel(ad adVar, t tVar, com.android.launcher3.d dVar) {
        this.CG = adVar;
        this.CN = new com.mimikko.mimikkoui.launcher3.customization.b(tVar, dVar);
    }

    protected static void h(Runnable runnable) {
        if (CJ.getThreadId() == Process.myTid()) {
            runnable.run();
        } else {
            CK.post(runnable);
        }
    }

    public void a(m.a aVar) {
        a(new com.android.launcher3.model.k(aVar));
    }

    public void az(String str) {
        HashSet hashSet = new HashSet();
        hashSet.add(str);
        a(new com.android.launcher3.model.d(2, Process.myUserHandle(), hashSet));
    }

    public void a(com.android.launcher3.util.w<List<Pair<aa, Object>>> wVar) {
        a(new com.mimikko.mimikkoui.launcher3.customization.model.b(wVar));
    }

    public com.android.launcher3.model.j ak(boolean z) {
        return new com.android.launcher3.model.j(this.CG.getContext(), CO, z);
    }

    static void a(long j, aa aaVar, StackTraceElement[] stackTraceElementArr) {
        aa aaVar2 = CO.acS.get(j);
        if (aaVar2 == null || aaVar == aaVar2) {
            return;
        }
        if ((aaVar2 instanceof bb) && (aaVar instanceof bb)) {
            bb bbVar = (bb) aaVar2;
            bb bbVar2 = (bb) aaVar;
            if (bbVar.title.toString().equals(bbVar2.title.toString()) && bbVar.intent.filterEquals(bbVar2.intent) && bbVar.id == bbVar2.id && bbVar.ze == bbVar2.ze && bbVar.tH == bbVar2.tH && bbVar.tG == bbVar2.tG && bbVar.tN == bbVar2.tN && bbVar.tO == bbVar2.tO && bbVar.spanX == bbVar2.spanX && bbVar.spanY == bbVar2.spanY) {
                return;
            }
        }
        StringBuilder sb = new StringBuilder();
        sb.append("item: ");
        sb.append(aaVar != null ? aaVar.toString() : "null");
        sb.append("modelItem: ");
        sb.append(aaVar2 != null ? aaVar2.toString() : "null");
        sb.append("Error: ItemInfo passed to checkItemInfo doesn't match original");
        RuntimeException runtimeException = new RuntimeException(sb.toString());
        if (stackTraceElementArr != null) {
            runtimeException.setStackTrace(stackTraceElementArr);
            throw runtimeException;
        }
        throw runtimeException;
    }

    static void e(final aa aaVar) {
        final StackTraceElement[] stackTrace = new Throwable().getStackTrace();
        final long j = aaVar.id;
        h(new Runnable() { // from class: com.android.launcher3.LauncherModel.2
            @Override // java.lang.Runnable
            public void run() {
                synchronized (LauncherModel.CO) {
                    LauncherModel.a(j, aaVar, stackTrace);
                }
            }
        });
    }

    public static void a(Context context, ArrayList<Long> arrayList) {
        final ArrayList arrayList2 = new ArrayList(arrayList);
        final ContentResolver contentResolver = context.getContentResolver();
        final Uri uri = al.f.CONTENT_URI;
        Iterator it = arrayList2.iterator();
        while (it.hasNext()) {
            if (((Long) it.next()).longValue() < 0) {
                it.remove();
            }
        }
        h(new Runnable() { // from class: com.android.launcher3.LauncherModel.3
            @Override // java.lang.Runnable
            public void run() {
                ArrayList<ContentProviderOperation> arrayList3 = new ArrayList<>();
                arrayList3.add(ContentProviderOperation.newDelete(uri).build());
                int size = arrayList2.size();
                for (int i = 0; i < size; i++) {
                    ContentValues contentValues = new ContentValues();
                    contentValues.put(FileDownloadModel.ID, Long.valueOf(((Long) arrayList2.get(i)).longValue()));
                    contentValues.put(al.f.Fb, Integer.valueOf(i));
                    arrayList3.add(ContentProviderOperation.newInsert(uri).withValues(contentValues).build());
                }
                try {
                    contentResolver.applyBatch(LauncherProvider.AUTHORITY, arrayList3);
                    synchronized (LauncherModel.CO) {
                        LauncherModel.CO.acX.clear();
                        LauncherModel.CO.acX.addAll(arrayList2);
                    }
                } catch (Exception e) {
                    throw new RuntimeException(e);
                }
            }
        });
    }

    public void a(b bVar) {
        synchronized (this.mLock) {
            com.android.launcher3.util.v.ta();
            this.CM = new WeakReference<>(bVar);
        }
    }

    @Override // com.android.launcher3.compat.i.a
    public void onPackageChanged(String str, UserHandle userHandle) {
        a(new com.android.launcher3.model.m(2, userHandle, str));
    }

    @Override // com.android.launcher3.compat.i.a
    public void onPackageRemoved(String str, UserHandle userHandle) {
        a(userHandle, str);
    }

    public void a(UserHandle userHandle, String... strArr) {
        a(new com.android.launcher3.model.m(3, userHandle, strArr));
    }

    @Override // com.android.launcher3.compat.i.a
    public void onPackageAdded(String str, UserHandle userHandle) {
        a(new com.android.launcher3.model.m(1, userHandle, str));
    }

    @Override // com.android.launcher3.compat.i.a
    public void onPackagesAvailable(String[] strArr, UserHandle userHandle, boolean z) {
        a(new com.android.launcher3.model.m(2, userHandle, strArr));
    }

    @Override // com.android.launcher3.compat.i.a
    public void onPackagesUnavailable(String[] strArr, UserHandle userHandle, boolean z) {
        if (z) {
            return;
        }
        a(new com.android.launcher3.model.m(4, userHandle, strArr));
    }

    @Override // com.android.launcher3.compat.i.a
    public void onPackagesSuspended(String[] strArr, UserHandle userHandle) {
        a(new com.android.launcher3.model.m(5, userHandle, strArr));
    }

    @Override // com.android.launcher3.compat.i.a
    public void onPackagesUnsuspended(String[] strArr, UserHandle userHandle) {
        a(new com.android.launcher3.model.m(6, userHandle, strArr));
    }

    @Override // com.android.launcher3.compat.i.a
    public void onShortcutsChanged(String str, List<com.android.launcher3.shortcuts.e> list, UserHandle userHandle) {
        a(new com.android.launcher3.model.n(str, list, userHandle, true));
    }

    public void a(String str, List<com.android.launcher3.shortcuts.e> list, UserHandle userHandle) {
        a(new com.android.launcher3.model.n(str, list, userHandle, false));
    }

    @Override // android.content.BroadcastReceiver
    public void onReceive(final Context context, Intent intent) {
        b le;
        String action = intent.getAction();
        if ("android.intent.action.LOCALE_CHANGED".equals(action)) {
            la();
            return;
        }
        if ("android.intent.action.MANAGED_PROFILE_ADDED".equals(action) || "android.intent.action.MANAGED_PROFILE_REMOVED".equals(action)) {
            com.android.launcher3.compat.s.ap(context).oZ();
            la();
            return;
        }
        if ("android.intent.action.MANAGED_PROFILE_AVAILABLE".equals(action) || "android.intent.action.MANAGED_PROFILE_UNAVAILABLE".equals(action) || "android.intent.action.MANAGED_PROFILE_UNLOCKED".equals(action)) {
            UserHandle userHandle = (UserHandle) intent.getParcelableExtra("android.intent.extra.USER");
            if (userHandle != null) {
                if ("android.intent.action.MANAGED_PROFILE_AVAILABLE".equals(action) || "android.intent.action.MANAGED_PROFILE_UNAVAILABLE".equals(action)) {
                    a(new com.android.launcher3.model.m(7, userHandle, new String[0]));
                }
                if ("android.intent.action.MANAGED_PROFILE_UNAVAILABLE".equals(action) || "android.intent.action.MANAGED_PROFILE_UNLOCKED".equals(action)) {
                    a(new com.android.launcher3.model.o(userHandle));
                    return;
                }
                return;
            }
            return;
        }
        if ("android.intent.action.WALLPAPER_CHANGED".equals(action)) {
            com.android.launcher3.dynamicui.c.av(context);
            b le2 = le();
            bgl.d(TAG, "Launcher3 ACTION_WALLPAPER_CHANGED");
            if (le2 != null) {
                le2.kl();
            }
            X(context);
            return;
        }
        if ("android.intent.action.TIME_SET".equals(action) || "android.intent.action.TIME_TICK".equals(action) || "android.intent.action.TIMEZONE_CHANGED".equals(action)) {
            h(new Runnable() { // from class: com.android.launcher3.-$$Lambda$LauncherModel$cYBxaxG5sv-I-ZCs0doKivdgkHc
                @Override // java.lang.Runnable
                public final void run() {
                    LauncherModel.this.lh();
                }
            });
            return;
        }
        if ("android.intent.action.CLOSE_SYSTEM_DIALOGS".equals(action)) {
            String stringExtra = intent.getStringExtra("reason");
            bgl.d(TAG, "receive close system dialogs reason=" + stringExtra);
            if (!TextUtils.equals("homekey", stringExtra) || !com.mimikko.common.utils.h.a(context, com.mimikko.common.settings.b.bLa, false) || com.mimikko.mimikkoui.desktopresolver.b.aal().cD(this.CG.getContext()) || (le = le()) == null) {
                return;
            }
            final boolean hasFocus = le.hasFocus();
            bhp.d(new Runnable() { // from class: com.android.launcher3.-$$Lambda$LauncherModel$utO0jGZaogfxboAxSqBspMgNR7c
                @Override // java.lang.Runnable
                public final void run() {
                    LauncherModel.b(context, hasFocus);
                }
            }, 10L);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static /* synthetic */ void b(Context context, boolean z) {
        bgl.d(TAG, "startLauncher.....");
        Intent intent = new Intent(context, (Class<?>) MimikkoLauncher.class);
        intent.setAction("android.intent.action.MAIN");
        intent.addFlags(CommonNetImpl.FLAG_AUTH);
        intent.putExtra("home_has_focus", z);
        com.mimikko.common.utils.b.h(context, intent);
    }

    /* JADX INFO: Access modifiers changed from: private */
    @WorkerThread
    /* renamed from: kY, reason: merged with bridge method [inline-methods] */
    public void lh() {
        Set<String> fN = bfl.aty().fN(this.CG.getContext());
        if (fN == null || fN.isEmpty()) {
            return;
        }
        bjm.d(TAG, "onTimeChanged RefreshCalendar pkgs=" + fN);
        a(new com.android.launcher3.model.m(2, com.android.launcher3.compat.r.oY(), (String[]) fN.toArray(new String[fN.size()])));
    }

    public boolean X(Context context) {
        if (!com.mimikko.common.utils.h.a(context, com.mimikko.common.settings.b.bKT, false)) {
            return false;
        }
        final Context applicationContext = context.getApplicationContext();
        h(new Runnable() { // from class: com.android.launcher3.-$$Lambda$LauncherModel$Gq3azcjarl0EeN1dWJHCqyHebO4
            @Override // java.lang.Runnable
            public final void run() {
                LauncherModel.this.Z(applicationContext);
            }
        });
        return true;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void Z(Context context) {
        bg aa = at.aa(context);
        bgl.d(TAG, "mayRefreshWallpaperColorMode: WallpaperPartMode=" + aa);
        a(aa);
    }

    public void kZ() {
        a(bg.mA());
    }

    @AnyThread
    private void a(@NonNull final bg bgVar) {
        this.CF.execute(new Runnable() { // from class: com.android.launcher3.-$$Lambda$LauncherModel$0X_hCXEi_BvRJuX5biYe1yuubuE
            @Override // java.lang.Runnable
            public final void run() {
                LauncherModel.this.b(bgVar);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void b(bg bgVar) {
        b le = le();
        if (le != null) {
            le.a(bgVar);
        }
    }

    public void la() {
        synchronized (this.mLock) {
            lc();
            this.CL = false;
        }
        lb();
    }

    public void lb() {
        b le = le();
        if (le == null || le.jV()) {
            return;
        }
        ad(le.jW());
    }

    public boolean b(b bVar) {
        return this.CM != null && this.CM.get() == bVar;
    }

    public boolean ad(int i) {
        InstallShortcutReceiver.W(2);
        synchronized (this.mLock) {
            if (this.CM != null && this.CM.get() != null) {
                final b bVar = this.CM.get();
                this.CF.execute(new Runnable() { // from class: com.android.launcher3.LauncherModel.4
                    @Override // java.lang.Runnable
                    public void run() {
                        bVar.jX();
                    }
                });
                lc();
                com.android.launcher3.model.h hVar = new com.android.launcher3.model.h(this.CG, CO, this.CN, i, this.CM);
                if (this.CL && !this.CI) {
                    hVar.rw();
                    hVar.ry();
                    hVar.rx();
                    hVar.rz();
                    return true;
                }
                a(hVar);
            }
            return false;
        }
    }

    public void lc() {
        synchronized (this.mLock) {
            com.android.launcher3.model.i iVar = this.CH;
            this.CH = null;
            if (iVar != null) {
                iVar.rC();
            }
        }
    }

    public void a(com.android.launcher3.model.h hVar) {
        synchronized (this.mLock) {
            lc();
            this.CH = new com.mimikko.mimikkoui.launcher3.customization.model.f(this.CG, this.CN, CO, hVar);
            h(this.CH);
        }
    }

    public static ArrayList<Long> Y(Context context) {
        return hh.c(context.getContentResolver().query(al.f.CONTENT_URI, null, null, null, al.f.Fb));
    }

    public void b(final m.a aVar) {
        a(new com.android.launcher3.model.b() { // from class: com.android.launcher3.LauncherModel.5
            @Override // com.android.launcher3.model.b
            public void a(ad adVar, com.android.launcher3.model.c cVar, com.android.launcher3.b bVar) {
                bVar.a(adVar.getContext(), aVar);
                if (bVar.ph.isEmpty()) {
                    return;
                }
                final ArrayList arrayList = new ArrayList(bVar.ph);
                bVar.ph.clear();
                a(new a() { // from class: com.android.launcher3.LauncherModel.5.1
                    @Override // com.android.launcher3.LauncherModel.a
                    public void execute(b bVar2) {
                        bVar2.e(arrayList);
                    }
                });
            }
        });
    }

    public class c implements AutoCloseable {
        private final com.android.launcher3.model.i Df;

        private c(com.android.launcher3.model.i iVar) throws CancellationException {
            synchronized (LauncherModel.this.mLock) {
                if (LauncherModel.this.CH != iVar) {
                    throw new CancellationException("Loader already stopped");
                }
                this.Df = iVar;
                LauncherModel.this.CI = true;
                LauncherModel.this.CL = false;
            }
        }

        public void commit() {
            synchronized (LauncherModel.this.mLock) {
                LauncherModel.this.CL = true;
            }
        }

        @Override // java.lang.AutoCloseable
        public void close() {
            synchronized (LauncherModel.this.mLock) {
                if (LauncherModel.this.CH == this.Df) {
                    LauncherModel.this.CH = null;
                }
                LauncherModel.this.CI = false;
            }
        }
    }

    public c a(com.android.launcher3.model.i iVar) throws CancellationException {
        return new c(iVar);
    }

    public void ld() {
        if (bf.Jr) {
            CK.removeCallbacks(this.CP);
            CK.post(this.CP);
        }
    }

    public void a(HashSet<String> hashSet, UserHandle userHandle) {
        a(new com.android.launcher3.model.d(1, userHandle, hashSet));
    }

    public void a(d dVar) {
        dVar.a(this.CG, this, CO, this.CN, this.CF);
        h(dVar);
    }

    public void a(final bb bbVar, final com.android.launcher3.shortcuts.e eVar) {
        b(new com.android.launcher3.util.w<bb>() { // from class: com.android.launcher3.LauncherModel.6
            @Override // com.android.launcher3.util.w
            /* renamed from: iL, reason: merged with bridge method [inline-methods] */
            public bb get() {
                bbVar.b(eVar, LauncherModel.this.CG.getContext());
                bbVar.zi = LauncherIcons.createShortcutIcon(eVar, LauncherModel.this.CG.getContext());
                return bbVar;
            }
        });
    }

    public void b(final com.android.launcher3.util.w<bb> wVar) {
        a(new com.android.launcher3.model.b() { // from class: com.android.launcher3.LauncherModel.7
            @Override // com.android.launcher3.model.b
            public void a(ad adVar, com.android.launcher3.model.c cVar, com.android.launcher3.b bVar) {
                bb bbVar = (bb) wVar.get();
                ArrayList<bb> arrayList = new ArrayList<>();
                arrayList.add(bbVar);
                b(arrayList, bbVar.yl);
            }
        });
    }

    public void c(@Nullable final com.android.launcher3.util.u uVar) {
        a(new com.android.launcher3.model.b() { // from class: com.android.launcher3.LauncherModel.8
            @Override // com.android.launcher3.model.b
            public void a(ad adVar, com.android.launcher3.model.c cVar, com.android.launcher3.b bVar) {
                cVar.adb.a(adVar, uVar);
                b(cVar);
            }
        });
    }

    public void a(String str, FileDescriptor fileDescriptor, PrintWriter printWriter, String[] strArr) {
        if (strArr.length > 0 && TextUtils.equals(strArr[0], "--all")) {
            printWriter.println(str + "All apps list: size=" + this.CN.pg.size());
            Iterator<e> it = this.CN.pg.iterator();
            while (it.hasNext()) {
                e next = it.next();
                printWriter.println(str + "   title=\"" + ((Object) next.title) + "\" iconBitmap=" + next.zi + " componentName=" + next.componentName.getPackageName());
            }
        }
        CO.dump(str, fileDescriptor, printWriter, strArr);
    }

    public b le() {
        if (this.CM != null) {
            return this.CM.get();
        }
        return null;
    }

    public static Looper lf() {
        return CJ.getLooper();
    }

    public static void ae(int i) {
        Process.setThreadPriority(CJ.getThreadId(), i);
    }

    public void lg() {
        this.CL = false;
    }

    public static boolean a(Context context, bb bbVar) {
        List<com.android.launcher3.shortcuts.e> a2;
        if (bbVar.ze != 6) {
            return false;
        }
        com.android.launcher3.shortcuts.f c2 = com.android.launcher3.shortcuts.f.c(bbVar.intent, bbVar.yl);
        com.android.launcher3.shortcuts.a aM = com.android.launcher3.shortcuts.a.aM(context);
        if (aM.sn() && (a2 = aM.a(c2.componentName.getPackageName(), c2.componentName.getClassName(), c2.yl)) != null && !a2.isEmpty()) {
            for (com.android.launcher3.shortcuts.e eVar : a2) {
                if (c2.equals(com.android.launcher3.shortcuts.f.a(eVar))) {
                    bbVar.zi = LauncherIcons.createShortcutIcon(eVar, context, bbVar.zi);
                    return true;
                }
            }
        }
        return false;
    }
}
