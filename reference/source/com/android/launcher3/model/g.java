package com.android.launcher3.model;

import android.content.ComponentName;
import android.content.ContentValues;
import android.content.Context;
import android.content.Intent;
import android.database.Cursor;
import android.database.CursorWrapper;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.net.Uri;
import android.os.UserHandle;
import android.text.TextUtils;
import android.util.Log;
import android.util.LongSparseArray;
import com.android.launcher3.aa;
import com.android.launcher3.ab;
import com.android.launcher3.ad;
import com.android.launcher3.al;
import com.android.launcher3.bb;
import com.android.launcher3.bf;
import com.android.launcher3.compat.s;
import com.android.launcher3.graphics.LauncherIcons;
import com.android.launcher3.t;
import com.android.launcher3.util.d;
import com.android.launcher3.y;
import com.liulishuo.filedownloader.model.FileDownloadModel;
import def.hc;
import java.net.URISyntaxException;
import java.security.InvalidParameterException;
import java.util.ArrayList;

/* compiled from: LoaderCursor.java */
/* loaded from: classes.dex */
public class g extends CursorWrapper {
    private static final String TAG = "LoaderCursor";
    public final LongSparseArray<UserHandle> adN;
    protected final y adO;
    protected final ArrayList<Long> adP;
    protected final ArrayList<Long> adQ;
    protected final com.android.launcher3.util.n<com.android.launcher3.util.h> adR;
    protected final int adS;
    protected final int adT;
    protected final int adU;
    public final int adV;
    protected final int adW;
    protected final int adX;
    protected final int adY;
    private final int adZ;
    protected final int aea;
    protected final int aeb;
    protected final int aec;
    protected final int aed;
    public long aee;
    public int aef;
    public long id;
    protected final Context mContext;
    protected final t pk;
    protected final int screenIndex;
    public long tH;
    protected final s xn;
    public UserHandle yl;
    public int ze;

    public g(Cursor cursor, ad adVar) {
        super(cursor);
        this.adN = new LongSparseArray<>();
        this.adP = new ArrayList<>();
        this.adQ = new ArrayList<>();
        this.adR = new com.android.launcher3.util.n<>();
        this.mContext = adVar.getContext();
        this.pk = adVar.kw();
        this.adO = adVar.kA();
        this.xn = s.ap(this.mContext);
        this.adU = getColumnIndexOrThrow(al.b.ICON);
        this.adS = getColumnIndexOrThrow(al.b.ICON_PACKAGE);
        this.adT = getColumnIndexOrThrow(al.b.ICON_RESOURCE);
        this.adV = getColumnIndexOrThrow("title");
        this.adW = getColumnIndexOrThrow(FileDownloadModel.ID);
        this.adX = getColumnIndexOrThrow(al.d.Es);
        this.adY = getColumnIndexOrThrow(al.b.ITEM_TYPE);
        this.screenIndex = getColumnIndexOrThrow(al.d.Ev);
        this.adZ = getColumnIndexOrThrow(al.d.Ew);
        this.aea = getColumnIndexOrThrow(al.d.Ex);
        this.aeb = getColumnIndexOrThrow("profileId");
        this.aec = getColumnIndexOrThrow(al.d.RESTORED);
        this.aed = getColumnIndexOrThrow(al.b.INTENT);
    }

    @Override // android.database.CursorWrapper, android.database.Cursor
    public boolean moveToNext() {
        boolean moveToNext = super.moveToNext();
        if (moveToNext) {
            this.ze = getInt(this.adY);
            this.tH = getInt(this.adX);
            this.id = getLong(this.adW);
            this.aee = getInt(this.aeb);
            this.yl = this.adN.get(this.aee);
            this.aef = getInt(this.aec);
        }
        return moveToNext;
    }

    public Intent rp() {
        String string = getString(this.aed);
        try {
            if (TextUtils.isEmpty(string)) {
                return null;
            }
            return Intent.parseUri(string, 0);
        } catch (URISyntaxException unused) {
            Log.e(TAG, "Error parsing Intent");
            return null;
        }
    }

    public bb rq() {
        bb bbVar = new bb();
        bbVar.yl = this.yl;
        bbVar.ze = this.ze;
        bbVar.title = getTitle();
        bbVar.zi = j(bbVar);
        if (bbVar.zi == null) {
            bbVar.zi = this.pk.b(bbVar.yl);
        }
        return bbVar;
    }

    /* JADX WARN: Removed duplicated region for block: B:18:0x0066  */
    /* JADX WARN: Removed duplicated region for block: B:9:0x0039  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public Bitmap j(bb bbVar) {
        Bitmap bitmap;
        if (this.ze == 1) {
            String string = getString(this.adS);
            String string2 = getString(this.adT);
            if (!TextUtils.isEmpty(string) || !TextUtils.isEmpty(string2)) {
                bbVar.Iv = new Intent.ShortcutIconResource();
                bbVar.Iv.packageName = string;
                bbVar.Iv.resourceName = string2;
                bitmap = LauncherIcons.createIconBitmap(bbVar.Iv, this.mContext);
                if (bitmap == null) {
                    byte[] blob = getBlob(this.adU);
                    try {
                        bitmap = LauncherIcons.createIconBitmap(BitmapFactory.decodeByteArray(blob, 0, blob.length), this.mContext);
                    } catch (Exception e) {
                        Log.e(TAG, "Failed to load icon for info " + bbVar, e);
                        return null;
                    }
                }
                if (bitmap == null) {
                    Log.e(TAG, "Failed to load icon for info " + bbVar);
                }
                return bitmap;
            }
        }
        bitmap = null;
        if (bitmap == null) {
        }
        if (bitmap == null) {
        }
        return bitmap;
    }

    protected String getTitle() {
        String string = getString(this.adV);
        return TextUtils.isEmpty(string) ? "" : bf.b(string);
    }

    public bb f(Intent intent) {
        bb bbVar = new bb();
        bbVar.yl = this.yl;
        bbVar.intent = intent;
        bbVar.zi = j(bbVar);
        if (bbVar.zi == null) {
            this.pk.a((ab) bbVar, false);
        }
        if (ac(1)) {
            String title = getTitle();
            if (!TextUtils.isEmpty(title)) {
                bbVar.title = bf.b(title);
            }
        } else if (ac(2)) {
            if (TextUtils.isEmpty(bbVar.title)) {
                bbVar.title = getTitle();
            }
        } else {
            throw new InvalidParameterException("Invalid restoreType " + this.aef);
        }
        bbVar.xC = this.xn.a(bbVar.title, bbVar.yl);
        bbVar.ze = this.ze;
        bbVar.status = this.aef;
        return bbVar;
    }

    public bb a(Intent intent, boolean z, boolean z2) {
        if (this.yl == null) {
            Log.d(TAG, "Null user found in getShortcutInfo");
            return null;
        }
        ComponentName component = intent.getComponent();
        if (component == null) {
            Log.d(TAG, "Missing component found in getShortcutInfo");
            return null;
        }
        Intent intent2 = new Intent("android.intent.action.MAIN", (Uri) null);
        intent2.addCategory("android.intent.category.LAUNCHER");
        intent2.setComponent(component);
        com.android.launcher3.compat.f b = com.android.launcher3.compat.i.an(this.mContext).b(intent2, this.yl);
        if (b == null && !z) {
            Log.d(TAG, "Missing activity found in getShortcutInfo: " + component);
            return null;
        }
        bb bbVar = new bb();
        bbVar.ze = 0;
        bbVar.yl = this.yl;
        bbVar.intent = intent2;
        this.pk.a(bbVar, b, z2);
        if (this.pk.a(bbVar.zi, this.yl)) {
            Bitmap j = j(bbVar);
            if (j == null) {
                j = bbVar.zi;
            }
            bbVar.zi = j;
        }
        if (b != null && com.android.launcher3.util.t.c(b.getApplicationInfo())) {
            bbVar.pt = 4;
        }
        if (TextUtils.isEmpty(bbVar.title)) {
            bbVar.title = getTitle();
        }
        if (bbVar.title == null) {
            bbVar.title = component.getClassName();
        }
        bbVar.xC = this.xn.a(bbVar.title, bbVar.yl);
        return bbVar;
    }

    public com.android.launcher3.util.d rr() {
        return new com.android.launcher3.util.d(this.mContext, new d.a("_id= ?", new String[]{Long.toString(this.id)}));
    }

    public void aM(String str) {
        hc.e(TAG, str);
        this.adP.add(Long.valueOf(this.id));
    }

    public boolean rs() {
        if (this.adP.size() <= 0) {
            return false;
        }
        this.mContext.getContentResolver().delete(al.d.CONTENT_URI, bf.a(FileDownloadModel.ID, this.adP), null);
        return true;
    }

    public void rt() {
        if (this.aef != 0) {
            this.adQ.add(Long.valueOf(this.id));
            this.aef = 0;
        }
    }

    public boolean ac(int i) {
        return (i & this.aef) != 0;
    }

    public void ru() {
        if (this.adQ.size() > 0) {
            ContentValues contentValues = new ContentValues();
            contentValues.put(al.d.RESTORED, (Integer) 0);
            this.mContext.getContentResolver().update(al.d.CONTENT_URI, contentValues, bf.a(FileDownloadModel.ID, this.adQ), null);
        }
    }

    public boolean rv() {
        return this.tH == -100 || this.tH == -101;
    }

    public void l(aa aaVar) {
        aaVar.id = this.id;
        aaVar.tH = this.tH;
        aaVar.tG = getInt(this.screenIndex);
        aaVar.tN = getInt(this.adZ);
        aaVar.tO = getInt(this.aea);
    }

    public void a(aa aaVar, c cVar) {
        if (a(aaVar, cVar.acX)) {
            cVar.a(this.mContext, aaVar, false);
        } else {
            aM("Item position overlap");
        }
    }

    protected boolean a(aa aaVar, ArrayList<Long> arrayList) {
        long j = aaVar.tG;
        if (aaVar.tH == -101) {
            if (this.adO.Z((int) aaVar.tG)) {
                Log.e(TAG, "Error loading shortcut into hotseat " + aaVar + " into position (" + aaVar.tG + ":" + aaVar.tN + "," + aaVar.tO + ") occupied by all apps");
                return false;
            }
            com.android.launcher3.util.h hVar = this.adR.get(-101L);
            if (aaVar.tG >= this.adO.numHotseatIcons) {
                Log.e(TAG, "Error loading shortcut " + aaVar + " into hotseat position " + aaVar.tG + ", position out of bounds: (0 to " + (this.adO.numHotseatIcons - 1) + ")");
                return false;
            }
            if (hVar != null) {
                if (hVar.amu[(int) aaVar.tG][0]) {
                    Log.e(TAG, "Error loading shortcut into hotseat " + aaVar + " into position (" + aaVar.tG + ":" + aaVar.tN + "," + aaVar.tO + ") already occupied");
                    return false;
                }
                hVar.amu[(int) aaVar.tG][0] = true;
                return true;
            }
            com.android.launcher3.util.h hVar2 = new com.android.launcher3.util.h(this.adO.numHotseatIcons, 1);
            hVar2.amu[(int) aaVar.tG][0] = true;
            this.adR.put(-101L, hVar2);
            return true;
        }
        if (aaVar.tH != -100) {
            return true;
        }
        if (!arrayList.contains(Long.valueOf(aaVar.tG))) {
            return false;
        }
        int i = this.adO.numColumns;
        int i2 = this.adO.numRows;
        if ((aaVar.tH == -100 && aaVar.tN < 0) || aaVar.tO < 0 || aaVar.tN + aaVar.spanX > i || aaVar.tO + aaVar.spanY > i2) {
            Log.e(TAG, "Error loading shortcut " + aaVar + " into cell (" + j + "-" + aaVar.tG + ":" + aaVar.tN + "," + aaVar.tO + ") out of screen bounds ( " + i + "x" + i2 + ")");
            return false;
        }
        if (!this.adR.containsKey(aaVar.tG)) {
            int i3 = i + 1;
            com.android.launcher3.util.h hVar3 = new com.android.launcher3.util.h(i3, i2 + 1);
            if (aaVar.tG == 0) {
                hVar3.a(0, 0, i3, 1, false);
            }
            this.adR.put(aaVar.tG, hVar3);
        }
        com.android.launcher3.util.h hVar4 = this.adR.get(aaVar.tG);
        if (hVar4.b(aaVar.tN, aaVar.tO, aaVar.spanX, aaVar.spanY)) {
            hVar4.b(aaVar, true);
            return true;
        }
        Log.e(TAG, "Error loading shortcut " + aaVar + " into cell (" + j + "-" + aaVar.tG + ":" + aaVar.tN + "," + aaVar.tN + "," + aaVar.spanX + "," + aaVar.spanY + ") already occupied");
        return false;
    }
}
