package com.android.launcher3;

import android.content.ComponentName;
import android.content.ContentValues;
import android.content.Context;
import android.content.pm.PackageInfo;
import android.content.pm.PackageManager;
import android.content.res.Resources;
import android.database.Cursor;
import android.database.SQLException;
import android.database.sqlite.SQLiteDatabase;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.PorterDuff;
import android.graphics.PorterDuffXfermode;
import android.graphics.Rect;
import android.graphics.RectF;
import android.graphics.drawable.Drawable;
import android.os.AsyncTask;
import android.os.CancellationSignal;
import android.os.Handler;
import android.os.UserHandle;
import android.support.annotation.Nullable;
import android.util.Log;
import android.util.LongSparseArray;
import com.android.launcher3.al;
import com.android.launcher3.ba;
import com.android.launcher3.graphics.LauncherIcons;
import com.android.launcher3.graphics.ShadowGenerator;
import com.android.launcher3.widget.WidgetCell;
import com.umeng.socialize.sina.params.ShareRequestParam;
import java.util.ArrayList;
import java.util.Collections;
import java.util.HashMap;
import java.util.HashSet;
import java.util.Iterator;
import java.util.Set;
import java.util.WeakHashMap;
import java.util.concurrent.Callable;
import java.util.concurrent.ExecutionException;

/* compiled from: WidgetPreviewLoader.java */
/* loaded from: classes.dex */
public class bh {
    private static final boolean DEBUG = false;
    private static final String TAG = "WidgetPreviewLoader";
    private final com.android.launcher3.compat.b JL;
    private final a JM;
    private final Context mContext;
    private final t pk;
    private final com.android.launcher3.compat.s xn;
    private final HashMap<String, long[]> JJ = new HashMap<>();
    final Set<Bitmap> JK = Collections.newSetFromMap(new WeakHashMap());
    private final ap xl = new ap();
    final Handler xu = new Handler(LauncherModel.lf());

    public bh(Context context, t tVar) {
        this.mContext = context;
        this.pk = tVar;
        this.JL = com.android.launcher3.compat.b.am(context);
        this.xn = com.android.launcher3.compat.s.ap(context);
        this.JM = new a(context);
    }

    public CancellationSignal a(com.android.launcher3.model.p pVar, int i, int i2, WidgetCell widgetCell, boolean z) {
        b bVar = new b(new c(pVar.componentName, pVar.yl, i + "x" + i2), pVar, i, i2, widgetCell, z);
        bVar.executeOnExecutor(bf.THREAD_POOL_EXECUTOR, new Void[0]);
        CancellationSignal cancellationSignal = new CancellationSignal();
        cancellationSignal.setOnCancelListener(bVar);
        return cancellationSignal;
    }

    /* compiled from: WidgetPreviewLoader.java */
    private static class a extends com.android.launcher3.util.y {
        private static final String COLUMN_SIZE = "size";
        private static final int DB_VERSION = 9;
        private static final String JP = "packageName";
        private static final String JQ = "preview_bitmap";
        private static final String xF = "shortcut_and_widget_previews";
        private static final String xH = "componentName";
        private static final String xI = "profileId";
        private static final String xJ = "lastUpdated";
        private static final String xK = "version";

        public a(Context context) {
            super(context, ai.CA, 9, xF);
        }

        @Override // com.android.launcher3.util.y
        public void f(SQLiteDatabase sQLiteDatabase) {
            sQLiteDatabase.execSQL("CREATE TABLE IF NOT EXISTS shortcut_and_widget_previews (componentName TEXT NOT NULL, profileId INTEGER NOT NULL, size TEXT NOT NULL, packageName TEXT NOT NULL, lastUpdated INTEGER NOT NULL DEFAULT 0, version INTEGER NOT NULL DEFAULT 0, preview_bitmap BLOB, PRIMARY KEY (componentName, profileId, size) );");
        }
    }

    void a(c cVar, long[] jArr, Bitmap bitmap) {
        ContentValues contentValues = new ContentValues();
        contentValues.put(al.a.xH, cVar.componentName.flattenToShortString());
        contentValues.put("profileId", Long.valueOf(this.xn.getSerialNumberForUser(cVar.yl)));
        contentValues.put("size", cVar.Kc);
        contentValues.put("packageName", cVar.componentName.getPackageName());
        contentValues.put(ShareRequestParam.REQ_PARAM_VERSION, Long.valueOf(jArr[0]));
        contentValues.put("lastUpdated", Long.valueOf(jArr[1]));
        contentValues.put("preview_bitmap", bf.i(bitmap));
        this.JM.e(contentValues);
    }

    public void iB() {
        this.JM.clear();
    }

    public void a(String str, UserHandle userHandle) {
        a(str, userHandle, this.xn.getSerialNumberForUser(userHandle));
    }

    private void a(String str, UserHandle userHandle, long j) {
        synchronized (this.JJ) {
            this.JJ.remove(str);
        }
        this.JM.a("packageName = ? AND profileId = ?", new String[]{str, Long.toString(j)});
    }

    public void a(ArrayList<? extends com.android.launcher3.util.b> arrayList, @Nullable com.android.launcher3.util.u uVar) {
        Cursor cursor;
        int i;
        com.android.launcher3.util.v.sZ();
        LongSparseArray longSparseArray = new LongSparseArray();
        Iterator<? extends com.android.launcher3.util.b> it = arrayList.iterator();
        while (it.hasNext()) {
            com.android.launcher3.util.b next = it.next();
            long serialNumberForUser = this.xn.getSerialNumberForUser(next.yl);
            HashSet hashSet = (HashSet) longSparseArray.get(serialNumberForUser);
            if (hashSet == null) {
                hashSet = new HashSet();
                longSparseArray.put(serialNumberForUser, hashSet);
            }
            hashSet.add(next.componentName.getPackageName());
        }
        LongSparseArray longSparseArray2 = new LongSparseArray();
        long serialNumberForUser2 = uVar == null ? 0L : this.xn.getSerialNumberForUser(uVar.xA);
        Cursor cursor2 = null;
        try {
            try {
                cursor = this.JM.a(new String[]{"profileId", "packageName", "lastUpdated", ShareRequestParam.REQ_PARAM_VERSION}, null, null);
                while (true) {
                    try {
                        if (!cursor.moveToNext()) {
                            break;
                        }
                        long j = cursor.getLong(0);
                        String string = cursor.getString(1);
                        long j2 = cursor.getLong(2);
                        long j3 = cursor.getLong(3);
                        if (uVar == null || (string.equals(uVar.mPackageName) && j == serialNumberForUser2)) {
                            HashSet hashSet2 = (HashSet) longSparseArray.get(j);
                            if (hashSet2 != null && hashSet2.contains(string)) {
                                long[] aC = aC(string);
                                if (aC[0] == j3 && aC[1] == j2) {
                                }
                            }
                            HashSet hashSet3 = (HashSet) longSparseArray2.get(j);
                            if (hashSet3 == null) {
                                hashSet3 = new HashSet();
                                longSparseArray2.put(j, hashSet3);
                            }
                            hashSet3.add(string);
                        }
                    } catch (SQLException e) {
                        e = e;
                        cursor2 = cursor;
                        Log.e(TAG, "Error updating widget previews", e);
                        if (cursor2 != null) {
                            cursor2.close();
                            return;
                        }
                        return;
                    } catch (Throwable th) {
                        th = th;
                        if (cursor != null) {
                            cursor.close();
                        }
                        throw th;
                    }
                }
                for (i = 0; i < longSparseArray2.size(); i++) {
                    long keyAt = longSparseArray2.keyAt(i);
                    UserHandle userForSerialNumber = this.xn.getUserForSerialNumber(keyAt);
                    Iterator it2 = ((HashSet) longSparseArray2.valueAt(i)).iterator();
                    while (it2.hasNext()) {
                        a((String) it2.next(), userForSerialNumber, keyAt);
                    }
                }
                if (cursor != null) {
                    cursor.close();
                }
            } catch (SQLException e2) {
                e = e2;
            }
        } catch (Throwable th2) {
            th = th2;
            cursor = cursor2;
        }
    }

    /* JADX WARN: Code restructure failed: missing block: B:26:0x0064, code lost:
    
        if (r10 != null) goto L32;
     */
    /* JADX WARN: Code restructure failed: missing block: B:27:0x0079, code lost:
    
        return null;
     */
    /* JADX WARN: Code restructure failed: missing block: B:28:0x0076, code lost:
    
        r10.close();
     */
    /* JADX WARN: Code restructure failed: missing block: B:31:0x0074, code lost:
    
        if (r10 == null) goto L33;
     */
    /* JADX WARN: Removed duplicated region for block: B:36:0x007e  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    Bitmap a(c cVar, Bitmap bitmap, b bVar) {
        Cursor cursor;
        Cursor cursor2 = null;
        try {
            cursor = this.JM.a(new String[]{"preview_bitmap"}, "componentName = ? AND profileId = ? AND size = ?", new String[]{cVar.componentName.flattenToShortString(), Long.toString(this.xn.getSerialNumberForUser(cVar.yl)), cVar.Kc});
            try {
                try {
                    if (bVar.isCancelled()) {
                        if (cursor != null) {
                            cursor.close();
                        }
                        return null;
                    }
                    if (cursor.moveToNext()) {
                        byte[] blob = cursor.getBlob(0);
                        BitmapFactory.Options options = new BitmapFactory.Options();
                        options.inBitmap = bitmap;
                        try {
                            if (!bVar.isCancelled()) {
                                Bitmap decodeByteArray = BitmapFactory.decodeByteArray(blob, 0, blob.length, options);
                                if (cursor != null) {
                                    cursor.close();
                                }
                                return decodeByteArray;
                            }
                        } catch (Exception unused) {
                            if (cursor != null) {
                                cursor.close();
                            }
                            return null;
                        }
                    }
                } catch (SQLException e) {
                    e = e;
                    Log.w(TAG, "Error loading preview from DB", e);
                }
            } catch (Throwable th) {
                th = th;
                cursor2 = cursor;
                if (cursor2 != null) {
                    cursor2.close();
                }
                throw th;
            }
        } catch (SQLException e2) {
            e = e2;
            cursor = null;
        } catch (Throwable th2) {
            th = th2;
            if (cursor2 != null) {
            }
            throw th;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public Bitmap a(BaseActivity baseActivity, com.android.launcher3.model.p pVar, Bitmap bitmap, int i, int i2) {
        if (pVar.afg != null) {
            return a(baseActivity, pVar.afg, i, bitmap, (int[]) null);
        }
        return a(baseActivity, pVar.afh, i, i2, bitmap);
    }

    public Bitmap a(BaseActivity baseActivity, LauncherAppWidgetProviderInfo launcherAppWidgetProviderInfo, int i, Bitmap bitmap, int[] iArr) {
        Drawable drawable;
        int i2;
        int i3;
        Bitmap bitmap2 = bitmap;
        int i4 = i < 0 ? Integer.MAX_VALUE : i;
        if (launcherAppWidgetProviderInfo.previewImage != 0) {
            try {
                drawable = launcherAppWidgetProviderInfo.f(this.mContext, 0);
            } catch (OutOfMemoryError e) {
                Log.w(TAG, "Error loading widget preview for: " + launcherAppWidgetProviderInfo.provider, e);
                drawable = null;
            }
            if (drawable != null) {
                drawable = d(drawable);
            } else {
                Log.w(TAG, "Can't load widget preview drawable 0x" + Integer.toHexString(launcherAppWidgetProviderInfo.previewImage) + " for provider: " + launcherAppWidgetProviderInfo.provider);
            }
        } else {
            drawable = null;
        }
        boolean z = drawable != null;
        int i5 = launcherAppWidgetProviderInfo.spanX;
        int i6 = launcherAppWidgetProviderInfo.spanY;
        if (z && drawable.getIntrinsicWidth() > 0 && drawable.getIntrinsicHeight() > 0) {
            i3 = drawable.getIntrinsicWidth();
            i2 = drawable.getIntrinsicHeight();
        } else {
            k gT = baseActivity.gT();
            int min = Math.min(gT.vC, gT.vD);
            i2 = min * i6;
            i3 = min * i5;
        }
        if (iArr != null) {
            iArr[0] = i3;
        }
        float f = i3 > i4 ? i4 / i3 : 1.0f;
        if (f != 1.0f) {
            i3 = Math.max((int) (i3 * f), 1);
            i2 = Math.max((int) (i2 * f), 1);
        }
        Canvas canvas = new Canvas();
        if (bitmap2 == null) {
            bitmap2 = Bitmap.createBitmap(i3, i2, Bitmap.Config.ARGB_8888);
            canvas.setBitmap(bitmap2);
        } else {
            if (bitmap.getHeight() > i2) {
                bitmap2.reconfigure(bitmap.getWidth(), i2, bitmap.getConfig());
            }
            canvas.setBitmap(bitmap2);
            canvas.drawColor(0, PorterDuff.Mode.CLEAR);
        }
        int width = (bitmap2.getWidth() - i3) / 2;
        if (z) {
            drawable.setBounds(width, 0, i3 + width, i2);
            drawable.draw(canvas);
        } else {
            RectF a2 = a(canvas, i3, i2);
            Paint paint = new Paint(1);
            paint.setStyle(Paint.Style.STROKE);
            paint.setStrokeWidth(this.mContext.getResources().getDimension(ba.g.widget_preview_cell_divider_width));
            paint.setXfermode(new PorterDuffXfermode(PorterDuff.Mode.CLEAR));
            float f2 = a2.left;
            float width2 = a2.width() / i5;
            float f3 = f2;
            int i7 = 1;
            while (i7 < i5) {
                float f4 = f3 + width2;
                canvas.drawLine(f4, 0.0f, f4, i2, paint);
                i7++;
                f3 = f4;
            }
            float f5 = a2.top;
            float height = a2.height() / i6;
            for (int i8 = 1; i8 < i6; i8++) {
                f5 += height;
                canvas.drawLine(0.0f, f5, i3, f5, paint);
            }
            try {
                Drawable a3 = launcherAppWidgetProviderInfo.a(baseActivity, this.pk);
                if (a3 != null) {
                    int min2 = (int) Math.min(baseActivity.gT().vy * f, Math.min(a2.width(), a2.height()));
                    Drawable d = d(a3);
                    int i9 = (i3 - min2) / 2;
                    int i10 = (i2 - min2) / 2;
                    d.setBounds(i9, i10, i9 + min2, min2 + i10);
                    d.draw(canvas);
                }
            } catch (Resources.NotFoundException unused) {
            }
            canvas.setBitmap(null);
        }
        return bitmap2;
    }

    private RectF a(Canvas canvas, int i, int i2) {
        Resources resources = this.mContext.getResources();
        ShadowGenerator.Builder builder = new ShadowGenerator.Builder(-1);
        builder.shadowBlur = resources.getDimension(ba.g.widget_preview_shadow_blur);
        builder.radius = resources.getDimension(ba.g.widget_preview_corner_radius);
        builder.keyShadowDistance = resources.getDimension(ba.g.widget_preview_key_shadow_distance);
        builder.bounds.set(builder.shadowBlur, builder.shadowBlur, i - builder.shadowBlur, (i2 - builder.shadowBlur) - builder.keyShadowDistance);
        builder.drawShadow(canvas);
        return builder.bounds;
    }

    private Bitmap a(BaseActivity baseActivity, com.android.launcher3.compat.q qVar, int i, int i2, Bitmap bitmap) {
        int i3 = baseActivity.gT().vy;
        int dimensionPixelSize = baseActivity.getResources().getDimensionPixelSize(ba.g.widget_preview_shortcut_padding);
        int i4 = (dimensionPixelSize * 2) + i3;
        if (i2 < i4 || i < i4) {
            throw new RuntimeException("Max size is too small for preview");
        }
        Canvas canvas = new Canvas();
        if (bitmap == null || bitmap.getWidth() < i4 || bitmap.getHeight() < i4) {
            bitmap = Bitmap.createBitmap(i4, i4, Bitmap.Config.ARGB_8888);
            canvas.setBitmap(bitmap);
        } else {
            if (bitmap.getWidth() > i4 || bitmap.getHeight() > i4) {
                bitmap.reconfigure(i4, i4, bitmap.getConfig());
            }
            canvas.setBitmap(bitmap);
            canvas.drawColor(0, PorterDuff.Mode.CLEAR);
        }
        RectF a2 = a(canvas, i4, i4);
        Bitmap createScaledBitmapWithoutShadow = LauncherIcons.createScaledBitmapWithoutShadow(d(qVar.c(this.pk)), this.mContext, 0);
        Rect rect = new Rect(0, 0, createScaledBitmapWithoutShadow.getWidth(), createScaledBitmapWithoutShadow.getHeight());
        float f = i3;
        a2.set(0.0f, 0.0f, f, f);
        float f2 = dimensionPixelSize;
        a2.offset(f2, f2);
        canvas.drawBitmap(createScaledBitmapWithoutShadow, rect, a2, new Paint(3));
        canvas.setBitmap(null);
        return bitmap;
    }

    private Drawable d(final Drawable drawable) {
        try {
            return (Drawable) this.xl.submit(new Callable<Drawable>() { // from class: com.android.launcher3.bh.1
                @Override // java.util.concurrent.Callable
                /* renamed from: mB, reason: merged with bridge method [inline-methods] */
                public Drawable call() throws Exception {
                    return drawable.mutate();
                }
            }).get();
        } catch (InterruptedException e) {
            Thread.currentThread().interrupt();
            throw new RuntimeException(e);
        } catch (ExecutionException e2) {
            throw new RuntimeException(e2);
        }
    }

    long[] aC(String str) {
        long[] jArr;
        synchronized (this.JJ) {
            jArr = this.JJ.get(str);
            if (jArr == null) {
                jArr = new long[2];
                try {
                    PackageInfo packageInfo = this.mContext.getPackageManager().getPackageInfo(str, 8192);
                    jArr[0] = packageInfo.versionCode;
                    jArr[1] = packageInfo.lastUpdateTime;
                } catch (PackageManager.NameNotFoundException e) {
                    Log.e(TAG, "PackageInfo not found", e);
                }
                this.JJ.put(str, jArr);
            }
        }
        return jArr;
    }

    /* compiled from: WidgetPreviewLoader.java */
    public class b extends AsyncTask<Void, Void, Bitmap> implements CancellationSignal.OnCancelListener {
        final c JR;
        private final com.android.launcher3.model.p JS;
        private final int JT;
        private final int JU;
        private final WidgetCell JV;
        private final boolean JW;
        private final BaseActivity JX;
        long[] JY;
        Bitmap JZ;

        b(c cVar, com.android.launcher3.model.p pVar, int i, int i2, WidgetCell widgetCell, boolean z) {
            this.JR = cVar;
            this.JS = pVar;
            this.JT = i2;
            this.JU = i;
            this.JV = widgetCell;
            this.JW = z;
            this.JX = BaseActivity.K(this.JV.getContext());
        }

        /* JADX INFO: Access modifiers changed from: protected */
        @Override // android.os.AsyncTask
        /* renamed from: a, reason: merged with bridge method [inline-methods] */
        public Bitmap doInBackground(Void... voidArr) {
            Bitmap bitmap;
            long[] jArr = null;
            if (isCancelled()) {
                return null;
            }
            synchronized (bh.this.JK) {
                Iterator<Bitmap> it = bh.this.JK.iterator();
                while (true) {
                    if (!it.hasNext()) {
                        bitmap = null;
                        break;
                    }
                    bitmap = it.next();
                    if (bitmap != null && bitmap.isMutable() && bitmap.getWidth() == this.JU && bitmap.getHeight() == this.JT) {
                        bh.this.JK.remove(bitmap);
                        break;
                    }
                }
            }
            if (bitmap == null) {
                bitmap = Bitmap.createBitmap(this.JU, this.JT, Bitmap.Config.ARGB_8888);
            }
            Bitmap bitmap2 = bitmap;
            if (isCancelled()) {
                return bitmap2;
            }
            Bitmap a = bh.this.a(this.JR, bitmap2, this);
            if (isCancelled() || a != null) {
                return a;
            }
            if (this.JS.afh == null || this.JS.afh.oW()) {
                jArr = bh.this.aC((this.JS.afg == null || !this.JS.afg.Cs) ? this.JR.componentName.getPackageName() : bh.this.mContext.getPackageName());
            }
            this.JY = jArr;
            return bh.this.a(this.JX, this.JS, bitmap2, this.JU, this.JT);
        }

        /* JADX INFO: Access modifiers changed from: protected */
        @Override // android.os.AsyncTask
        public void onPostExecute(final Bitmap bitmap) {
            this.JV.b(bitmap, this.JW);
            if (this.JY != null) {
                bh.this.xu.post(new Runnable() { // from class: com.android.launcher3.bh.b.1
                    @Override // java.lang.Runnable
                    public void run() {
                        if (!b.this.isCancelled()) {
                            bh.this.a(b.this.JR, b.this.JY, bitmap);
                            b.this.JZ = bitmap;
                        } else {
                            synchronized (bh.this.JK) {
                                bh.this.JK.add(bitmap);
                            }
                        }
                    }
                });
            } else {
                this.JZ = bitmap;
            }
        }

        /* JADX INFO: Access modifiers changed from: protected */
        @Override // android.os.AsyncTask
        public void onCancelled(final Bitmap bitmap) {
            if (bitmap != null) {
                bh.this.xu.post(new Runnable() { // from class: com.android.launcher3.bh.b.2
                    @Override // java.lang.Runnable
                    public void run() {
                        synchronized (bh.this.JK) {
                            bh.this.JK.add(bitmap);
                        }
                    }
                });
            }
        }

        @Override // android.os.CancellationSignal.OnCancelListener
        public void onCancel() {
            cancel(true);
            if (this.JZ != null) {
                bh.this.xu.post(new Runnable() { // from class: com.android.launcher3.bh.b.3
                    @Override // java.lang.Runnable
                    public void run() {
                        synchronized (bh.this.JK) {
                            bh.this.JK.add(b.this.JZ);
                        }
                        b.this.JZ = null;
                    }
                });
            }
        }
    }

    /* compiled from: WidgetPreviewLoader.java */
    private static final class c extends com.android.launcher3.util.b {
        final String Kc;

        public c(ComponentName componentName, UserHandle userHandle, String str) {
            super(componentName, userHandle);
            this.Kc = str;
        }

        @Override // com.android.launcher3.util.b
        public int hashCode() {
            return super.hashCode() ^ this.Kc.hashCode();
        }

        @Override // com.android.launcher3.util.b
        public boolean equals(Object obj) {
            return super.equals(obj) && ((c) obj).Kc.equals(this.Kc);
        }
    }
}
