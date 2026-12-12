package com.tencent.bugly.crashreport.biz;

import android.content.ContentValues;
import android.content.Context;
import android.database.Cursor;
import com.liulishuo.filedownloader.model.FileDownloadModel;
import com.mimikko.mimikkoui.launcher_info_assistant.ui.usercard.UserCardPresenter;
import com.tencent.bugly.crashreport.common.strategy.StrategyBean;
import com.tencent.bugly.proguard.ad;
import com.tencent.bugly.proguard.ae;
import com.tencent.bugly.proguard.ah;
import com.tencent.bugly.proguard.aj;
import com.tencent.bugly.proguard.ak;
import com.tencent.bugly.proguard.am;
import com.tencent.bugly.proguard.an;
import com.tencent.bugly.proguard.ap;
import com.tencent.bugly.proguard.bd;
import com.tencent.bugly.proguard.be;
import com.tencent.bugly.proguard.bi;
import com.tencent.bugly.proguard.m;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;

/* compiled from: BUGLY */
/* loaded from: classes2.dex */
public class a {
    private Context a;
    private long b;
    private int c;
    private boolean d;

    public a(Context context, boolean z) {
        this.d = true;
        this.a = context;
        this.d = z;
    }

    private static UserInfoBean a(Context context, int i) {
        com.tencent.bugly.crashreport.common.info.a a = com.tencent.bugly.crashreport.common.info.a.a(context);
        UserInfoBean userInfoBean = new UserInfoBean();
        userInfoBean.b = i;
        userInfoBean.c = a.e;
        userInfoBean.d = a.g();
        userInfoBean.e = System.currentTimeMillis();
        userInfoBean.f = -1L;
        userInfoBean.n = a.o;
        userInfoBean.o = i != 1 ? 0 : 1;
        userInfoBean.l = a.a();
        userInfoBean.m = a.u;
        userInfoBean.g = a.v;
        userInfoBean.h = a.w;
        userInfoBean.i = a.x;
        userInfoBean.k = a.y;
        userInfoBean.r = a.B();
        userInfoBean.s = a.G();
        userInfoBean.p = a.H();
        userInfoBean.q = a.I();
        return userInfoBean;
    }

    public void a(int i, boolean z, long j) {
        com.tencent.bugly.crashreport.common.strategy.a a = com.tencent.bugly.crashreport.common.strategy.a.a();
        if (a != null && !a.c().h && i != 1 && i != 3) {
            an.e("UserInfo is disable", new Object[0]);
            return;
        }
        if (i == 1 || i == 3) {
            this.c++;
        }
        am.a().a(new RunnableC0108a(a(this.a, i), z), j);
    }

    public void a(long j) {
        am.a().a(new RunnableC0108a(null, true), j);
    }

    public void b(long j) {
        am.a().a(new c(j), j);
    }

    public void a() {
        this.b = ap.b() + 86400000;
        am.a().a(new b(), (this.b - System.currentTimeMillis()) + UserCardPresenter.cxy);
    }

    /* compiled from: BUGLY */
    /* renamed from: com.tencent.bugly.crashreport.biz.a$a, reason: collision with other inner class name */
    class RunnableC0108a implements Runnable {
        private boolean b;
        private UserInfoBean c;

        public RunnableC0108a(UserInfoBean userInfoBean, boolean z) {
            this.c = userInfoBean;
            this.b = z;
        }

        private void a(UserInfoBean userInfoBean) {
            com.tencent.bugly.crashreport.common.info.a b;
            if (userInfoBean == null || (b = com.tencent.bugly.crashreport.common.info.a.b()) == null) {
                return;
            }
            userInfoBean.j = b.e();
        }

        @Override // java.lang.Runnable
        public void run() {
            try {
                if (this.c != null) {
                    a(this.c);
                    an.c("[UserInfo] Record user info.", new Object[0]);
                    a.this.a(this.c, false);
                }
                if (this.b) {
                    a.this.b();
                }
            } catch (Throwable th) {
                if (an.a(th)) {
                    return;
                }
                th.printStackTrace();
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Removed duplicated region for block: B:118:0x0116  */
    /* JADX WARN: Removed duplicated region for block: B:76:0x00f2 A[Catch: all -> 0x018b, TryCatch #0 {, blocks: (B:3:0x0001, B:8:0x0007, B:12:0x000f, B:16:0x0017, B:18:0x001d, B:22:0x0027, B:24:0x003c, B:27:0x0045, B:29:0x004c, B:30:0x004f, B:32:0x0055, B:34:0x0069, B:36:0x0079, B:43:0x0081, B:45:0x008b, B:46:0x0090, B:48:0x0096, B:50:0x00a4, B:52:0x00b1, B:53:0x00b4, B:56:0x00c2, B:58:0x00c6, B:60:0x00cb, B:63:0x00d0, B:73:0x00d7, B:74:0x00ec, B:76:0x00f2, B:78:0x00f7, B:81:0x00ff, B:84:0x0117, B:86:0x011d, B:89:0x0126, B:91:0x012c, B:94:0x0135, B:97:0x013e, B:99:0x0146, B:102:0x014f, B:104:0x0160, B:105:0x0165, B:107:0x016a, B:108:0x016f, B:111:0x017d, B:115:0x016d, B:116:0x0163, B:119:0x0182, B:123:0x00e6), top: B:2:0x0001 }] */
    /* JADX WARN: Removed duplicated region for block: B:83:0x0114  */
    /* JADX WARN: Removed duplicated region for block: B:86:0x011d A[Catch: all -> 0x018b, TRY_LEAVE, TryCatch #0 {, blocks: (B:3:0x0001, B:8:0x0007, B:12:0x000f, B:16:0x0017, B:18:0x001d, B:22:0x0027, B:24:0x003c, B:27:0x0045, B:29:0x004c, B:30:0x004f, B:32:0x0055, B:34:0x0069, B:36:0x0079, B:43:0x0081, B:45:0x008b, B:46:0x0090, B:48:0x0096, B:50:0x00a4, B:52:0x00b1, B:53:0x00b4, B:56:0x00c2, B:58:0x00c6, B:60:0x00cb, B:63:0x00d0, B:73:0x00d7, B:74:0x00ec, B:76:0x00f2, B:78:0x00f7, B:81:0x00ff, B:84:0x0117, B:86:0x011d, B:89:0x0126, B:91:0x012c, B:94:0x0135, B:97:0x013e, B:99:0x0146, B:102:0x014f, B:104:0x0160, B:105:0x0165, B:107:0x016a, B:108:0x016f, B:111:0x017d, B:115:0x016d, B:116:0x0163, B:119:0x0182, B:123:0x00e6), top: B:2:0x0001 }] */
    /* JADX WARN: Removed duplicated region for block: B:89:0x0126 A[Catch: all -> 0x018b, TRY_ENTER, TryCatch #0 {, blocks: (B:3:0x0001, B:8:0x0007, B:12:0x000f, B:16:0x0017, B:18:0x001d, B:22:0x0027, B:24:0x003c, B:27:0x0045, B:29:0x004c, B:30:0x004f, B:32:0x0055, B:34:0x0069, B:36:0x0079, B:43:0x0081, B:45:0x008b, B:46:0x0090, B:48:0x0096, B:50:0x00a4, B:52:0x00b1, B:53:0x00b4, B:56:0x00c2, B:58:0x00c6, B:60:0x00cb, B:63:0x00d0, B:73:0x00d7, B:74:0x00ec, B:76:0x00f2, B:78:0x00f7, B:81:0x00ff, B:84:0x0117, B:86:0x011d, B:89:0x0126, B:91:0x012c, B:94:0x0135, B:97:0x013e, B:99:0x0146, B:102:0x014f, B:104:0x0160, B:105:0x0165, B:107:0x016a, B:108:0x016f, B:111:0x017d, B:115:0x016d, B:116:0x0163, B:119:0x0182, B:123:0x00e6), top: B:2:0x0001 }] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public synchronized void c() {
        boolean z;
        bi a;
        if (this.d) {
            ak a2 = ak.a();
            if (a2 == null) {
                return;
            }
            com.tencent.bugly.crashreport.common.strategy.a a3 = com.tencent.bugly.crashreport.common.strategy.a.a();
            if (a3 == null) {
                return;
            }
            if (!a3.b() || a2.b(1001)) {
                String str = com.tencent.bugly.crashreport.common.info.a.a(this.a).e;
                ArrayList arrayList = new ArrayList();
                final List<UserInfoBean> a4 = a(str);
                if (a4 != null) {
                    int size = a4.size() - 20;
                    if (size > 0) {
                        int i = 0;
                        while (i < a4.size() - 1) {
                            int i2 = i + 1;
                            for (int i3 = i2; i3 < a4.size(); i3++) {
                                if (a4.get(i).e > a4.get(i3).e) {
                                    UserInfoBean userInfoBean = a4.get(i);
                                    a4.set(i, a4.get(i3));
                                    a4.set(i3, userInfoBean);
                                }
                            }
                            i = i2;
                        }
                        for (int i4 = 0; i4 < size; i4++) {
                            arrayList.add(a4.get(i4));
                        }
                    }
                    Iterator<UserInfoBean> it = a4.iterator();
                    int i5 = 0;
                    while (it.hasNext()) {
                        UserInfoBean next = it.next();
                        if (next.f != -1) {
                            it.remove();
                            if (next.e < ap.b()) {
                                arrayList.add(next);
                            }
                        }
                        if (next.e > System.currentTimeMillis() - 600000 && (next.b == 1 || next.b == 4 || next.b == 3)) {
                            i5++;
                        }
                    }
                    if (i5 > 15) {
                        an.d("[UserInfo] Upload user info too many times in 10 min: %d", Integer.valueOf(i5));
                        z = false;
                        if (arrayList.size() > 0) {
                            a(arrayList);
                        }
                        if (z && a4.size() != 0) {
                            an.c("[UserInfo] Upload user info(size: %d)", Integer.valueOf(a4.size()));
                            a = ah.a(a4, this.c != 1 ? 1 : 2);
                            if (a != null) {
                                an.d("[UserInfo] Failed to create UserInfoPackage.", new Object[0]);
                                return;
                            }
                            byte[] a5 = ah.a((m) a);
                            if (a5 == null) {
                                an.d("[UserInfo] Failed to encode data.", new Object[0]);
                                return;
                            }
                            bd a6 = ah.a(this.a, a2.b ? 840 : 640, a5);
                            if (a6 == null) {
                                an.d("[UserInfo] Request package is null.", new Object[0]);
                                return;
                            }
                            aj ajVar = new aj() { // from class: com.tencent.bugly.crashreport.biz.a.1
                                @Override // com.tencent.bugly.proguard.aj
                                public void a(int i6) {
                                }

                                @Override // com.tencent.bugly.proguard.aj
                                public void a(int i6, be beVar, long j, long j2, boolean z2, String str2) {
                                    if (z2) {
                                        an.c("[UserInfo] Successfully uploaded user info.", new Object[0]);
                                        long currentTimeMillis = System.currentTimeMillis();
                                        for (UserInfoBean userInfoBean2 : a4) {
                                            userInfoBean2.f = currentTimeMillis;
                                            a.this.a(userInfoBean2, true);
                                        }
                                    }
                                }
                            };
                            StrategyBean c2 = com.tencent.bugly.crashreport.common.strategy.a.a().c();
                            ak.a().a(1001, a6, a2.b ? c2.r : c2.t, a2.b ? StrategyBean.b : StrategyBean.a, ajVar, this.c == 1);
                            return;
                        }
                        an.c("[UserInfo] There is no user info in local database.", new Object[0]);
                    }
                } else {
                    a4 = new ArrayList<>();
                }
                z = true;
                if (arrayList.size() > 0) {
                }
                if (z) {
                    an.c("[UserInfo] Upload user info(size: %d)", Integer.valueOf(a4.size()));
                    a = ah.a(a4, this.c != 1 ? 1 : 2);
                    if (a != null) {
                    }
                }
                an.c("[UserInfo] There is no user info in local database.", new Object[0]);
            }
        }
    }

    public void b() {
        am a = am.a();
        if (a != null) {
            a.a(new Runnable() { // from class: com.tencent.bugly.crashreport.biz.a.2
                @Override // java.lang.Runnable
                public void run() {
                    try {
                        a.this.c();
                    } catch (Throwable th) {
                        an.a(th);
                    }
                }
            });
        }
    }

    /* compiled from: BUGLY */
    class b implements Runnable {
        b() {
        }

        @Override // java.lang.Runnable
        public void run() {
            long currentTimeMillis = System.currentTimeMillis();
            if (currentTimeMillis < a.this.b) {
                am.a().a(a.this.new b(), (a.this.b - currentTimeMillis) + UserCardPresenter.cxy);
            } else {
                a.this.a(3, false, 0L);
                a.this.a();
            }
        }
    }

    /* compiled from: BUGLY */
    class c implements Runnable {
        private long b;

        public c(long j) {
            this.b = 21600000L;
            this.b = j;
        }

        @Override // java.lang.Runnable
        public void run() {
            a.this.b();
            a.this.b(this.b);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void a(UserInfoBean userInfoBean, boolean z) {
        List<UserInfoBean> a;
        if (userInfoBean == null) {
            return;
        }
        if (!z && userInfoBean.b != 1 && (a = a(com.tencent.bugly.crashreport.common.info.a.a(this.a).e)) != null && a.size() >= 20) {
            an.a("[UserInfo] There are too many user info in local: %d", Integer.valueOf(a.size()));
            return;
        }
        long a2 = ae.a().a("t_ui", a(userInfoBean), (ad) null, true);
        if (a2 >= 0) {
            an.c("[Database] insert %s success with ID: %d", "t_ui", Long.valueOf(a2));
            userInfoBean.a = a2;
        }
    }

    /* JADX WARN: Removed duplicated region for block: B:46:0x00cb  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public List<UserInfoBean> a(String str) {
        Cursor cursor;
        Throwable th;
        String str2;
        try {
            if (ap.a(str)) {
                str2 = null;
            } else {
                str2 = "_pc = '" + str + "'";
            }
            cursor = ae.a().a("t_ui", null, str2, null, null, true);
            if (cursor == null) {
                if (cursor != null) {
                    cursor.close();
                }
                return null;
            }
            try {
                try {
                    StringBuilder sb = new StringBuilder();
                    ArrayList arrayList = new ArrayList();
                    while (cursor.moveToNext()) {
                        UserInfoBean a = a(cursor);
                        if (a != null) {
                            arrayList.add(a);
                        } else {
                            try {
                                long j = cursor.getLong(cursor.getColumnIndex(FileDownloadModel.ID));
                                sb.append(" or ");
                                sb.append(FileDownloadModel.ID);
                                sb.append(" = ");
                                sb.append(j);
                            } catch (Throwable unused) {
                                an.d("[Database] unknown id.", new Object[0]);
                            }
                        }
                    }
                    String sb2 = sb.toString();
                    if (sb2.length() > 0) {
                        an.d("[Database] deleted %s error data %d", "t_ui", Integer.valueOf(ae.a().a("t_ui", sb2.substring(" or ".length()), (String[]) null, (ad) null, true)));
                    }
                    if (cursor != null) {
                        cursor.close();
                    }
                    return arrayList;
                } catch (Throwable th2) {
                    th = th2;
                    if (!an.a(th)) {
                        th.printStackTrace();
                    }
                    if (cursor != null) {
                        cursor.close();
                    }
                    return null;
                }
            } catch (Throwable th3) {
                th = th3;
                if (cursor != null) {
                    cursor.close();
                }
                throw th;
            }
        } catch (Throwable th4) {
            th = th4;
            cursor = null;
        }
    }

    public void a(List<UserInfoBean> list) {
        if (list == null || list.size() == 0) {
            return;
        }
        StringBuilder sb = new StringBuilder();
        for (int i = 0; i < list.size() && i < 50; i++) {
            UserInfoBean userInfoBean = list.get(i);
            sb.append(" or ");
            sb.append(FileDownloadModel.ID);
            sb.append(" = ");
            sb.append(userInfoBean.a);
        }
        String sb2 = sb.toString();
        if (sb2.length() > 0) {
            sb2 = sb2.substring(" or ".length());
        }
        String str = sb2;
        sb.setLength(0);
        try {
            an.c("[Database] deleted %s data %d", "t_ui", Integer.valueOf(ae.a().a("t_ui", str, (String[]) null, (ad) null, true)));
        } catch (Throwable th) {
            if (an.a(th)) {
                return;
            }
            th.printStackTrace();
        }
    }

    protected ContentValues a(UserInfoBean userInfoBean) {
        if (userInfoBean == null) {
            return null;
        }
        try {
            ContentValues contentValues = new ContentValues();
            if (userInfoBean.a > 0) {
                contentValues.put(FileDownloadModel.ID, Long.valueOf(userInfoBean.a));
            }
            contentValues.put("_tm", Long.valueOf(userInfoBean.e));
            contentValues.put("_ut", Long.valueOf(userInfoBean.f));
            contentValues.put("_tp", Integer.valueOf(userInfoBean.b));
            contentValues.put("_pc", userInfoBean.c);
            contentValues.put("_dt", ap.a(userInfoBean));
            return contentValues;
        } catch (Throwable th) {
            if (!an.a(th)) {
                th.printStackTrace();
            }
            return null;
        }
    }

    protected UserInfoBean a(Cursor cursor) {
        if (cursor == null) {
            return null;
        }
        try {
            byte[] blob = cursor.getBlob(cursor.getColumnIndex("_dt"));
            if (blob == null) {
                return null;
            }
            long j = cursor.getLong(cursor.getColumnIndex(FileDownloadModel.ID));
            UserInfoBean userInfoBean = (UserInfoBean) ap.a(blob, UserInfoBean.CREATOR);
            if (userInfoBean != null) {
                userInfoBean.a = j;
            }
            return userInfoBean;
        } catch (Throwable th) {
            if (!an.a(th)) {
                th.printStackTrace();
            }
            return null;
        }
    }
}
