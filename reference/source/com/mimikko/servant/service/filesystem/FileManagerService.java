package com.mimikko.servant.service.filesystem;

import android.annotation.SuppressLint;
import android.app.NotificationManager;
import android.content.Context;
import android.content.Intent;
import android.os.Parcelable;
import android.support.annotation.NonNull;
import android.support.annotation.Nullable;
import android.text.TextUtils;
import android.util.SparseArray;
import com.mimikko.servant.service.BootstrapService;
import com.mimikko.servant.service.a;
import com.mimikko.servant.service.filesystem.task.AbstractFileTaskReceiver;
import com.mimikko.servant.service.filesystem.task.FileTaskInfo;
import com.mimikko.servant.service.filesystem.task.a;
import com.mimikko.servant.utils.c;
import def.ati;
import def.bgl;
import def.bgp;
import def.bgw;
import def.bld;
import def.ib;
import def.ij;
import def.is;
import def.jr;
import io.reactivex.Observable;
import io.reactivex.functions.Consumer;
import io.reactivex.functions.Predicate;
import java.io.File;
import java.util.concurrent.ConcurrentHashMap;
import java.util.concurrent.CopyOnWriteArrayList;

/* loaded from: classes2.dex */
public final class FileManagerService extends a {
    private static final String TAG = "FileManagerService";
    public static final String djb = "file_system";
    public static final String dje = "play_and_pause";
    public static final String djf = "clear";
    public static final String djg = "command_cancel_notification";
    public static final String djh = "com.mimikko.common.permissions.FILE_TASK";
    public static final String djj = "info";
    public static final String djk = "extra_file_notification_id";
    public static final String djl = "delete_file";
    private CopyOnWriteArrayList<com.mimikko.servant.service.filesystem.task.a> djo;
    private FileTaskReceiver djp;
    public static final String djc = FileTaskInfo.Type.DOWNLOAD.name();
    public static final String djd = FileTaskInfo.Type.UNZIP.name();
    public static String dji = bgp.APPLICATION_ID + ".action_file_task_status";
    private static ConcurrentHashMap<String, String> djm = new ConcurrentHashMap<>();
    public static int djn = 0;

    @Override // com.mimikko.servant.service.a
    public String ayt() {
        return djb;
    }

    public FileManagerService(@NonNull BootstrapService bootstrapService) {
        super(bootstrapService);
        this.djo = new CopyOnWriteArrayList<>();
        this.djp = new FileTaskReceiver();
    }

    @Override // com.mimikko.servant.service.a
    public void onCreate() {
        super.onCreate();
        this.djp.register(this.diF);
    }

    @Override // com.mimikko.servant.service.a
    @SuppressLint({"CheckResult"})
    public void b(@NonNull String str, @NonNull Intent intent) {
        final FileTaskInfo fileTaskInfo = (FileTaskInfo) intent.getParcelableExtra(djj);
        if (dje.equals(str)) {
            Observable.fromIterable(this.djo).filter(new Predicate() { // from class: com.mimikko.servant.service.filesystem.-$$Lambda$FileManagerService$OOCVBWjFdZs2b2Q7Pi5boXU2Myc
                @Override // io.reactivex.functions.Predicate
                public final boolean test(Object obj) {
                    boolean d;
                    d = FileManagerService.d(FileTaskInfo.this, (com.mimikko.servant.service.filesystem.task.a) obj);
                    return d;
                }
            }).firstElement().subscribe(new Consumer() { // from class: com.mimikko.servant.service.filesystem.-$$Lambda$FileManagerService$0QmLtOB6gW0FVZWdzrFUwJiLRuE
                @Override // io.reactivex.functions.Consumer
                public final void accept(Object obj) {
                    FileManagerService.b((com.mimikko.servant.service.filesystem.task.a) obj);
                }
            });
            return;
        }
        if (djf.equals(str)) {
            if (Observable.fromIterable(this.djo).filter(new Predicate() { // from class: com.mimikko.servant.service.filesystem.-$$Lambda$FileManagerService$Wdpn0jjB60uIy_TONCHQR3z6Axw
                @Override // io.reactivex.functions.Predicate
                public final boolean test(Object obj) {
                    boolean c;
                    c = FileManagerService.c(FileTaskInfo.this, (com.mimikko.servant.service.filesystem.task.a) obj);
                    return c;
                }
            }).doOnNext(new Consumer() { // from class: com.mimikko.servant.service.filesystem.-$$Lambda$LrdWFJhvpMfKWIvlifO5Bn3r-p4
                @Override // io.reactivex.functions.Consumer
                public final void accept(Object obj) {
                    ((com.mimikko.servant.service.filesystem.task.a) obj).cancel();
                }
            }).count().blockingGet().longValue() <= 0) {
                this.djp.f(fileTaskInfo);
                return;
            }
            return;
        }
        if (djg.equals(str)) {
            int intExtra = intent.getIntExtra(djk, -1);
            if (intent.getBooleanExtra(djl, true) && fileTaskInfo.getUrl() != null && fileTaskInfo.getUrl().contains(ati.bJz)) {
                bgw.deleteFile(fileTaskInfo.getUrl());
            }
            NotificationManager notificationManager = (NotificationManager) getService().getApplicationContext().getSystemService("notification");
            if (notificationManager != null) {
                notificationManager.cancel(intExtra);
                return;
            }
            return;
        }
        try {
            a(new a.C0087a(getService()).j(fileTaskInfo).ayA());
        } catch (IllegalArgumentException e) {
            e.printStackTrace();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static /* synthetic */ boolean d(FileTaskInfo fileTaskInfo, com.mimikko.servant.service.filesystem.task.a aVar) throws Exception {
        return aVar.ayz().getId() == fileTaskInfo.getId();
    }

    /* renamed from: com.mimikko.servant.service.filesystem.FileManagerService$1, reason: invalid class name */
    static /* synthetic */ class AnonymousClass1 {
        static final /* synthetic */ int[] dfZ = new int[FileTaskInfo.Status.values().length];

        static {
            try {
                dfZ[FileTaskInfo.Status.PAUSE.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static /* synthetic */ void b(com.mimikko.servant.service.filesystem.task.a aVar) throws Exception {
        if (AnonymousClass1.dfZ[aVar.ayz().ayF().ordinal()] == 1) {
            aVar.restart();
        } else {
            aVar.pause();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static /* synthetic */ boolean c(FileTaskInfo fileTaskInfo, com.mimikko.servant.service.filesystem.task.a aVar) throws Exception {
        return aVar.ayz().getId() == fileTaskInfo.getId();
    }

    @Override // com.mimikko.servant.service.a
    public void onDestroy() {
        ib.c(this.djo).f(new ij() { // from class: com.mimikko.servant.service.filesystem.-$$Lambda$grOSHpvnij6w6_9s1HlPm5Wc440
            @Override // def.ij
            public final void accept(Object obj) {
                ((com.mimikko.servant.service.filesystem.task.a) obj).cancel();
            }
        });
        this.djo.clear();
        this.djp.unregister(this.diF);
        super.onDestroy();
    }

    public static void a(@NonNull Context context, @NonNull String str, @NonNull String str2, @Nullable Parcelable parcelable) {
        a(context, str, str2, parcelable, (String) null);
    }

    public static void a(@NonNull Context context, @NonNull String str, @NonNull String str2, @Nullable Parcelable parcelable, @Nullable String str3) {
        FileTaskInfo fileTaskInfo = new FileTaskInfo(str, str2, null, FileTaskInfo.Type.DOWNLOAD);
        fileTaskInfo.d(parcelable);
        fileTaskInfo.setMd5(str3);
        b(context, fileTaskInfo);
    }

    public static void b(@NonNull Context context, @NonNull FileTaskInfo fileTaskInfo) {
        try {
            fileTaskInfo.jN(jI(fileTaskInfo.getUrl()));
            Intent intent = new Intent(context, (Class<?>) BootstrapService.class);
            intent.setAction(djb);
            intent.putExtra(com.mimikko.servant.service.a.diE, djc);
            intent.putExtra(djj, fileTaskInfo);
            context.startService(intent);
        } catch (SecurityException e) {
            e.printStackTrace();
        }
    }

    public static void a(@NonNull Context context, @NonNull String str, String str2, @NonNull String str3, @Nullable Parcelable parcelable) {
        FileTaskInfo fileTaskInfo = new FileTaskInfo(str, str3, str2, FileTaskInfo.Type.UNZIP);
        fileTaskInfo.d(parcelable);
        c(context, fileTaskInfo);
    }

    public static void e(@NonNull Context context, @NonNull String str, String str2, @NonNull String str3) {
        a(context, str, str2, str3, (Parcelable) null);
    }

    public static void c(@NonNull Context context, @NonNull FileTaskInfo fileTaskInfo) {
        try {
            Intent intent = new Intent(context, (Class<?>) BootstrapService.class);
            intent.setAction(djb);
            intent.putExtra(com.mimikko.servant.service.a.diE, djd);
            intent.putExtra(djj, fileTaskInfo);
            context.startService(intent);
        } catch (SecurityException e) {
            e.printStackTrace();
        }
    }

    public static void d(@NonNull Context context, FileTaskInfo fileTaskInfo) {
        try {
            Intent intent = new Intent(context, (Class<?>) BootstrapService.class);
            intent.setAction(djb);
            intent.putExtra(com.mimikko.servant.service.a.diE, dje);
            intent.putExtra(djj, fileTaskInfo);
            context.startService(intent);
        } catch (SecurityException e) {
            e.printStackTrace();
        }
    }

    public static void e(@NonNull Context context, FileTaskInfo fileTaskInfo) {
        try {
            Intent intent = new Intent(context, (Class<?>) BootstrapService.class);
            intent.setAction(djb);
            intent.putExtra(com.mimikko.servant.service.a.diE, djf);
            intent.putExtra(djj, fileTaskInfo);
            context.startService(intent);
        } catch (SecurityException e) {
            e.printStackTrace();
        }
    }

    private synchronized boolean a(final com.mimikko.servant.service.filesystem.task.a aVar) {
        if (ib.c(this.djo).j(new is() { // from class: com.mimikko.servant.service.filesystem.-$$Lambda$cQi9RiOadDk9ljzUsFMICiFkloc
            @Override // def.is
            public final Object apply(Object obj) {
                return ((com.mimikko.servant.service.filesystem.task.a) obj).ayz();
            }
        }).d(new jr() { // from class: com.mimikko.servant.service.filesystem.-$$Lambda$FileManagerService$vU-y0Z7j1mGLp28BmLrsTE2Tbq4
            @Override // def.jr
            public final boolean test(Object obj) {
                boolean a;
                a = FileManagerService.a(com.mimikko.servant.service.filesystem.task.a.this, (FileTaskInfo) obj);
                return a;
            }
        }).count() > 0) {
            return false;
        }
        FileTaskInfo ayz = aVar.ayz();
        int i = djn;
        djn = i + 1;
        ayz.setId(i);
        this.djo.add(aVar);
        aVar.start();
        return true;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static /* synthetic */ boolean a(com.mimikko.servant.service.filesystem.task.a aVar, FileTaskInfo fileTaskInfo) {
        return fileTaskInfo.getUrl().equals(aVar.ayz().getUrl()) && fileTaskInfo.getTag().equals(aVar.ayz().getTag()) && fileTaskInfo.ayB().equals(aVar.ayz().ayB());
    }

    public synchronized void e(final FileTaskInfo fileTaskInfo) {
        if (fileTaskInfo == null) {
            return;
        }
        ib.c(this.djo).d(new jr() { // from class: com.mimikko.servant.service.filesystem.-$$Lambda$FileManagerService$fTIykLJov-CWexMjvFsEidUydBg
            @Override // def.jr
            public final boolean test(Object obj) {
                boolean b;
                b = FileManagerService.b(FileTaskInfo.this, (com.mimikko.servant.service.filesystem.task.a) obj);
                return b;
            }
        }).vi().d(new ij() { // from class: com.mimikko.servant.service.filesystem.-$$Lambda$FileManagerService$-3Dk9yuStSyhzm9yUqjD9mBLrH8
            @Override // def.ij
            public final void accept(Object obj) {
                FileManagerService.this.a(fileTaskInfo, (com.mimikko.servant.service.filesystem.task.a) obj);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static /* synthetic */ boolean b(FileTaskInfo fileTaskInfo, com.mimikko.servant.service.filesystem.task.a aVar) {
        return aVar.ayz().getId() == fileTaskInfo.getId();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void a(FileTaskInfo fileTaskInfo, com.mimikko.servant.service.filesystem.task.a aVar) {
        this.djo.remove(aVar);
        bgl.d(TAG, "removeTask: info = " + fileTaskInfo);
    }

    public static String jI(String str) {
        if (TextUtils.isEmpty(str)) {
            return null;
        }
        String str2 = djm.get(str);
        if (!TextUtils.isEmpty(str2)) {
            return str2;
        }
        String str3 = c.ayJ() + File.separator + System.currentTimeMillis() + "";
        djm.put(str, str3);
        return str3;
    }

    public class FileTaskReceiver extends AbstractFileTaskReceiver {
        private SparseArray<bld> djq = new SparseArray<>();

        public FileTaskReceiver() {
        }

        @Override // com.mimikko.servant.service.filesystem.task.AbstractFileTaskReceiver
        public void a(Context context, FileTaskInfo fileTaskInfo) {
            bld bldVar;
            FileTaskInfo.Status ayF = fileTaskInfo.ayF();
            if (ayF == FileTaskInfo.Status.COMPLETE || ayF == FileTaskInfo.Status.ERROR || ayF == FileTaskInfo.Status.CANCEL) {
                FileManagerService.this.e(fileTaskInfo);
                f(fileTaskInfo);
                return;
            }
            if (this.djq.indexOfKey(fileTaskInfo.getId()) < 0) {
                bldVar = new bld(context, fileTaskInfo);
                this.djq.put(fileTaskInfo.getId(), bldVar);
            } else {
                bldVar = this.djq.get(fileTaskInfo.getId());
            }
            bldVar.f(context, fileTaskInfo);
        }

        public void f(FileTaskInfo fileTaskInfo) {
            bld bldVar = this.djq.get(fileTaskInfo.getId());
            if (bldVar != null) {
                bldVar.h(fileTaskInfo);
                this.djq.remove(fileTaskInfo.getId());
            }
        }
    }
}
