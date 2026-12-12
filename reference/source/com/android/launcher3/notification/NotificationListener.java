package com.android.launcher3.notification;

import android.annotation.TargetApi;
import android.app.Notification;
import android.os.Handler;
import android.os.Looper;
import android.os.Message;
import android.service.notification.NotificationListenerService;
import android.service.notification.StatusBarNotification;
import android.support.annotation.Nullable;
import android.support.v4.app.NotificationCompat;
import android.text.TextUtils;
import android.util.Pair;
import com.android.launcher3.LauncherModel;
import com.android.launcher3.SettingsActivity;
import com.android.launcher3.bf;
import com.android.launcher3.util.u;
import com.android.launcher3.util.z;
import def.bjm;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collections;
import java.util.HashSet;
import java.util.List;

@TargetApi(21)
/* loaded from: classes.dex */
public class NotificationListener extends NotificationListenerService {
    public static final String TAG = "NotificationListener";
    private static final int agf = 1;
    private static final int agg = 2;
    private static final int agh = 3;
    private static NotificationListener agi;
    private static b agj;
    private static boolean agk;
    private static boolean agl;
    private z BI;
    private final NotificationListenerService.Ranking agn = new NotificationListenerService.Ranking();
    private final Handler.Callback ago = new Handler.Callback() { // from class: com.android.launcher3.notification.NotificationListener.1
        @Override // android.os.Handler.Callback
        public boolean handleMessage(Message message) {
            Object arrayList;
            switch (message.what) {
                case 1:
                    NotificationListener.this.agm.obtainMessage(message.what, message.obj).sendToTarget();
                    break;
                case 2:
                    NotificationListener.this.agm.obtainMessage(message.what, message.obj).sendToTarget();
                    break;
                case 3:
                    if (NotificationListener.agk) {
                        try {
                            arrayList = NotificationListener.this.a(NotificationListener.this.getActiveNotifications());
                        } catch (Exception e) {
                            bjm.e(NotificationListener.TAG, "Exception: failed to fetch notifications msg=" + e.getMessage());
                            arrayList = new ArrayList();
                        }
                    } else {
                        arrayList = new ArrayList();
                    }
                    NotificationListener.this.agm.obtainMessage(message.what, arrayList).sendToTarget();
                    break;
            }
            return true;
        }
    };
    private final Handler.Callback agp = new Handler.Callback() { // from class: com.android.launcher3.notification.NotificationListener.2
        @Override // android.os.Handler.Callback
        public boolean handleMessage(Message message) {
            switch (message.what) {
                case 1:
                    if (NotificationListener.agj != null) {
                        a aVar = (a) message.obj;
                        NotificationListener.agj.a(aVar.afP, aVar.agr, aVar.ags);
                        break;
                    }
                    break;
                case 2:
                    if (NotificationListener.agj != null) {
                        Pair pair = (Pair) message.obj;
                        NotificationListener.agj.a((u) pair.first, (c) pair.second);
                        break;
                    }
                    break;
                case 3:
                    if (NotificationListener.agj != null) {
                        NotificationListener.agj.s((List) message.obj);
                        break;
                    }
                    break;
            }
            return true;
        }
    };
    private final Handler xu = new Handler(LauncherModel.lf(), this.ago);
    private final Handler agm = new Handler(Looper.getMainLooper(), this.agp);

    public interface b {
        void a(u uVar, c cVar);

        void a(u uVar, c cVar, boolean z);

        void s(List<StatusBarNotification> list);
    }

    public NotificationListener() {
        agi = this;
    }

    @Override // android.app.Service
    public void onCreate() {
        super.onCreate();
        agl = true;
        this.BI = new z.a(getContentResolver()) { // from class: com.android.launcher3.notification.NotificationListener.3
            @Override // com.android.launcher3.util.z
            public void ah(boolean z) {
                if (z || !bf.Js) {
                    return;
                }
                NotificationListener.this.requestUnbind();
            }
        };
        this.BI.b(SettingsActivity.If, new String[0]);
    }

    @Override // android.service.notification.NotificationListenerService, android.app.Service
    public void onDestroy() {
        super.onDestroy();
        agl = false;
        this.BI.unregister();
    }

    @Nullable
    public static NotificationListener rQ() {
        if (agk) {
            return agi;
        }
        return null;
    }

    public static void a(b bVar) {
        agj = bVar;
        NotificationListener rQ = rQ();
        if (rQ != null) {
            rQ.rS();
        } else {
            if (agl || agj == null) {
                return;
            }
            agj.s(Collections.emptyList());
        }
    }

    public static void rR() {
        agj = null;
    }

    @Override // android.service.notification.NotificationListenerService
    public void onListenerConnected() {
        super.onListenerConnected();
        agk = true;
        rS();
    }

    private void rS() {
        this.xu.obtainMessage(3).sendToTarget();
    }

    @Override // android.service.notification.NotificationListenerService
    public void onListenerDisconnected() {
        super.onListenerDisconnected();
        agk = false;
    }

    @Override // android.service.notification.NotificationListenerService
    public void onNotificationPosted(StatusBarNotification statusBarNotification) {
        super.onNotificationPosted(statusBarNotification);
        this.xu.obtainMessage(1, new a(statusBarNotification)).sendToTarget();
    }

    @Override // android.service.notification.NotificationListenerService
    public StatusBarNotification[] getActiveNotifications(String[] strArr) {
        try {
            return super.getActiveNotifications(strArr);
        } catch (SecurityException unused) {
            return null;
        }
    }

    private class a {
        final u afP;
        final c agr;
        final boolean ags;

        a(StatusBarNotification statusBarNotification) {
            this.afP = u.d(statusBarNotification);
            this.agr = c.a(statusBarNotification);
            this.ags = NotificationListener.this.c(statusBarNotification);
        }
    }

    @Override // android.service.notification.NotificationListenerService
    public void onNotificationRemoved(StatusBarNotification statusBarNotification) {
        super.onNotificationRemoved(statusBarNotification);
        if (b(statusBarNotification)) {
            this.xu.obtainMessage(2, new Pair(u.d(statusBarNotification), c.a(statusBarNotification))).sendToTarget();
        }
    }

    private boolean b(StatusBarNotification statusBarNotification) {
        return (statusBarNotification == null || statusBarNotification.getNotification() == null || TextUtils.isEmpty(statusBarNotification.getPackageName())) ? false : true;
    }

    public List<StatusBarNotification> r(List<c> list) {
        StatusBarNotification[] activeNotifications = getActiveNotifications((String[]) c.q(list).toArray(new String[list.size()]));
        return activeNotifications == null ? Collections.emptyList() : Arrays.asList(activeNotifications);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public List<StatusBarNotification> a(StatusBarNotification[] statusBarNotificationArr) {
        if (statusBarNotificationArr == null) {
            return null;
        }
        HashSet hashSet = new HashSet();
        for (int i = 0; i < statusBarNotificationArr.length; i++) {
            if (c(statusBarNotificationArr[i])) {
                hashSet.add(Integer.valueOf(i));
            }
        }
        ArrayList arrayList = new ArrayList(statusBarNotificationArr.length - hashSet.size());
        for (int i2 = 0; i2 < statusBarNotificationArr.length; i2++) {
            if (!hashSet.contains(Integer.valueOf(i2))) {
                arrayList.add(statusBarNotificationArr[i2]);
            }
        }
        return arrayList;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public boolean c(StatusBarNotification statusBarNotification) {
        Notification notification = statusBarNotification.getNotification();
        if (bf.Jq) {
            getCurrentRanking().getRanking(statusBarNotification.getKey(), this.agn);
            if (!this.agn.canShowBadge()) {
                return true;
            }
            if (this.agn.getChannel().getId().equals("miscellaneous") && (notification.flags & 2) != 0) {
                return true;
            }
        }
        return ((notification.flags & 512) != 0) || (TextUtils.isEmpty(notification.extras.getCharSequence(NotificationCompat.EXTRA_TITLE)) && TextUtils.isEmpty(notification.extras.getCharSequence(NotificationCompat.EXTRA_TEXT)));
    }
}
