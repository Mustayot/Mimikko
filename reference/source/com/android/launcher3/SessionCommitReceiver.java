package com.android.launcher3;

import android.annotation.TargetApi;
import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.content.SharedPreferences;
import android.content.pm.PackageInstaller;
import android.content.pm.ResolveInfo;
import android.database.Cursor;
import android.net.Uri;
import android.os.AsyncTask;
import android.os.Process;
import android.os.UserHandle;
import android.text.TextUtils;
import android.util.Log;
import java.util.List;

@TargetApi(26)
/* loaded from: classes.dex */
public class SessionCommitReceiver extends BroadcastReceiver {
    private static final String Ib = ".addtohomescreen";
    public static final String Ic = "pref_add_icon_to_home";
    public static final String Id = "pref_add_icon_to_home_initialized";
    private static final String TAG = "SessionCommitReceiver";

    @Override // android.content.BroadcastReceiver
    public void onReceive(Context context, Intent intent) {
        if (ab(context) && bf.Jq) {
            PackageInstaller.SessionInfo sessionInfo = (PackageInstaller.SessionInfo) intent.getParcelableExtra("android.content.pm.extra.SESSION");
            UserHandle userHandle = (UserHandle) intent.getParcelableExtra("android.intent.extra.USER");
            if (!Process.myUserHandle().equals(userHandle) || (!TextUtils.isEmpty(sessionInfo.getAppPackageName()) && sessionInfo.getInstallReason() == 4)) {
                c(context, sessionInfo.getAppPackageName(), userHandle);
            }
        }
    }

    public static void c(Context context, String str, UserHandle userHandle) {
        List<com.android.launcher3.compat.f> activityList = com.android.launcher3.compat.i.an(context).getActivityList(str, userHandle);
        if (activityList == null || activityList.isEmpty()) {
            return;
        }
        InstallShortcutReceiver.b(activityList.get(0), context);
    }

    public static boolean ab(Context context) {
        return bf.getPrefs(context).getBoolean(Ic, true);
    }

    public static void ac(Context context) {
        if (bf.Jq) {
            SharedPreferences prefs = bf.getPrefs(context);
            if (prefs.getAll().isEmpty()) {
                prefs.edit().putBoolean(Ic, true).apply();
            } else {
                if (prefs.contains(Id)) {
                    return;
                }
                new a(context).executeOnExecutor(bf.THREAD_POOL_EXECUTOR, new Void[0]);
            }
        }
    }

    private static class a extends AsyncTask<Void, Void, Void> {
        private final Context mContext;

        a(Context context) {
            this.mContext = context;
        }

        /* JADX INFO: Access modifiers changed from: protected */
        @Override // android.os.AsyncTask
        public Void doInBackground(Void... voidArr) {
            bf.getPrefs(this.mContext).edit().putBoolean(SessionCommitReceiver.Ic, mp()).putBoolean(SessionCommitReceiver.Id, true).apply();
            return null;
        }

        public boolean mp() {
            Cursor query;
            boolean moveToNext;
            ResolveInfo resolveActivity = this.mContext.getPackageManager().resolveActivity(new Intent("android.intent.action.MAIN").addCategory("android.intent.category.APP_MARKET"), 1114112);
            if (resolveActivity == null) {
                return true;
            }
            Cursor cursor = null;
            Cursor cursor2 = null;
            try {
                try {
                    query = this.mContext.getContentResolver().query(Uri.parse("content://" + resolveActivity.activityInfo.packageName + SessionCommitReceiver.Ib), null, null, null, null);
                } catch (Throwable th) {
                    th = th;
                }
            } catch (Exception e) {
                e = e;
            }
            try {
                moveToNext = query.moveToNext();
                cursor = moveToNext;
            } catch (Exception e2) {
                cursor2 = query;
                e = e2;
                Log.d(SessionCommitReceiver.TAG, "Error reading add to homescreen preference", e);
                cursor = cursor2;
                if (cursor2 != null) {
                    cursor2.close();
                    cursor = cursor2;
                }
                return true;
            } catch (Throwable th2) {
                th = th2;
                cursor = query;
                if (cursor != null) {
                    cursor.close();
                }
                throw th;
            }
            if (moveToNext) {
                boolean z = query.getInt(query.getColumnIndexOrThrow("value")) != 0;
                if (query != null) {
                    query.close();
                }
                return z;
            }
            if (query != null) {
                query.close();
                cursor = moveToNext;
            }
            return true;
        }
    }
}
