package com.mimikko.mimikkoui.launcher3.customization.model;

import android.content.ComponentName;
import android.content.ContentValues;
import android.content.Context;
import android.database.Cursor;
import android.database.sqlite.SQLiteDatabase;
import android.database.sqlite.SQLiteException;
import android.os.Handler;
import android.os.UserHandle;
import android.text.TextUtils;
import android.util.Log;
import com.android.launcher3.LauncherModel;
import com.android.launcher3.ai;
import com.android.launcher3.al;
import com.android.launcher3.compat.s;
import com.android.launcher3.util.y;
import java.util.ArrayList;
import java.util.HashSet;
import java.util.List;

/* compiled from: AppHiderModel.java */
/* loaded from: classes2.dex */
public class a {
    private static final String TAG = "AppHiderModel";
    static final Object cqN = new Object();
    private Context context;
    private final C0063a cqO;
    final s xn;
    final Handler xu = new Handler(LauncherModel.lf());

    public a(Context context) {
        this.context = context;
        this.cqO = new C0063a(context);
        this.xn = s.ap(context);
    }

    private void a(ComponentName componentName, UserHandle userHandle, boolean z) {
        this.cqO.e(b(componentName, userHandle, z));
    }

    private void f(ComponentName componentName, UserHandle userHandle) {
        this.cqO.a("componentName LIKE ? AND profileId = ?", new String[]{componentName.flattenToString(), Long.toString(this.xn.getSerialNumberForUser(userHandle))});
    }

    private ContentValues b(ComponentName componentName, UserHandle userHandle, boolean z) {
        ContentValues contentValues = new ContentValues();
        contentValues.put(al.a.xH, componentName.flattenToString());
        contentValues.put("profileId", Long.valueOf(this.xn.getSerialNumberForUser(userHandle)));
        contentValues.put(al.a.Eo, Boolean.valueOf(z));
        return contentValues;
    }

    public void c(final com.mimikko.mimikkoui.launcher3.customization.apphider.b bVar) {
        this.xu.post(new Runnable() { // from class: com.mimikko.mimikkoui.launcher3.customization.model.-$$Lambda$a$26D2E35eFhHV8NDiS8A8UC8XnY4
            @Override // java.lang.Runnable
            public final void run() {
                a.this.e(bVar);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void e(com.mimikko.mimikkoui.launcher3.customization.apphider.b bVar) {
        a(bVar.getComponentName(), bVar.getUser(), true);
    }

    public void a(final com.mimikko.mimikkoui.launcher3.customization.apphider.b bVar) {
        this.xu.post(new Runnable() { // from class: com.mimikko.mimikkoui.launcher3.customization.model.-$$Lambda$a$j6CSrrnbkmSd0i9Y-KHs3DFfWGs
            @Override // java.lang.Runnable
            public final void run() {
                a.this.d(bVar);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void d(com.mimikko.mimikkoui.launcher3.customization.apphider.b bVar) {
        f(bVar.getComponentName(), bVar.getUser());
    }

    public void aI(List<com.mimikko.mimikkoui.launcher3.customization.apphider.b> list) {
        if (list == null || list.size() < 1) {
            return;
        }
        final ArrayList arrayList = new ArrayList(list.size());
        for (com.mimikko.mimikkoui.launcher3.customization.apphider.b bVar : list) {
            arrayList.add(b(bVar.getComponentName(), bVar.getUser(), bVar.gL()));
        }
        this.xu.post(new Runnable() { // from class: com.mimikko.mimikkoui.launcher3.customization.model.-$$Lambda$a$N77CWrPCer02oZl6UmVTS3HWI0g
            @Override // java.lang.Runnable
            public final void run() {
                a.this.aJ(arrayList);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void aJ(List list) {
        this.cqO.d(list, al.a.En);
    }

    /* compiled from: AppHiderModel.java */
    /* renamed from: com.mimikko.mimikkoui.launcher3.customization.model.a$a, reason: collision with other inner class name */
    private static final class C0063a extends y {
        private static final String En = "app_hide";
        private static final String Eo = "is_hide";
        private static final int cqP = 1;
        private static final String xH = "componentName";
        private static final String xI = "profileId";

        @Override // com.android.launcher3.util.y
        protected void f(SQLiteDatabase sQLiteDatabase) {
        }

        C0063a(Context context) {
            super(context, ai.Cw, 27, "app_hide");
        }
    }

    /* JADX WARN: Removed duplicated region for block: B:38:0x006b  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public HashSet<com.android.launcher3.util.b> alu() {
        Cursor cursor;
        SQLiteException e;
        HashSet<com.android.launcher3.util.b> hashSet = new HashSet<>();
        Cursor cursor2 = null;
        try {
            try {
                cursor = this.cqO.a(new String[]{al.a.xH, al.a.Eo, "profileId"}, null, null);
                while (cursor.moveToNext()) {
                    try {
                        boolean z = false;
                        String string = cursor.getString(0);
                        if (!TextUtils.isEmpty(string)) {
                            ComponentName unflattenFromString = ComponentName.unflattenFromString(string);
                            if (cursor.getInt(1) != 0) {
                                z = true;
                            }
                            UserHandle userForSerialNumber = this.xn.getUserForSerialNumber(cursor.getInt(2));
                            if (z) {
                                hashSet.add(new com.android.launcher3.util.b(unflattenFromString, userForSerialNumber));
                            }
                        }
                    } catch (SQLiteException e2) {
                        e = e2;
                        Log.d(TAG, "Error reading icon cache", e);
                        if (cursor != null) {
                            cursor.close();
                        }
                        return hashSet;
                    }
                }
                if (cursor != null) {
                    cursor.close();
                }
                return hashSet;
            } catch (Throwable th) {
                th = th;
                if (0 != 0) {
                    cursor2.close();
                }
                throw th;
            }
        } catch (SQLiteException e3) {
            cursor = null;
            e = e3;
        } catch (Throwable th2) {
            th = th2;
            if (0 != 0) {
            }
            throw th;
        }
    }
}
