package com.android.launcher3;

import android.annotation.TargetApi;
import android.content.Context;
import android.content.res.TypedArray;
import android.content.res.XmlResourceParser;
import android.graphics.Point;
import android.util.DisplayMetrics;
import android.util.Xml;
import android.view.Display;
import android.view.WindowManager;
import com.android.launcher3.ba;
import io.reactivex.annotations.NonNull;
import java.io.IOException;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Comparator;
import java.util.Iterator;
import org.xmlpull.v1.XmlPullParserException;

/* compiled from: InvariantDeviceProfile.java */
/* loaded from: classes.dex */
public class y {
    private static final String TAG = "InvariantDeviceProfile";
    private static float yB = 60.0f;
    private static final float yC = 48.0f;
    private static float yD = 3.0f;
    private static float yE = 5.0f;
    private static float yF = 100000.0f;
    public static final int yG = 1;
    public static final int yH = 2;
    public static final int yI = 3;
    public static final int yJ = 4;
    public static final int yK = 5;
    public static final int yL = 6;
    int defaultLayoutId;
    int demoModeLayoutId;
    public int gridSizeId;

    @Deprecated
    int minAllAppsPredictionColumns;
    String name;
    public int numColumns;
    public int numFolderColumns;
    public int numFolderRows;
    public int numHotseatIcons;
    public int numRows;
    float yM;
    float yN;
    public float yO;
    public float yP;
    public int yQ;
    public int yR;
    public float yS;
    public float yT;
    public float yU;
    public k yV;
    public k yW;
    public Point yX;
    public Point yY;
    public int yZ;

    private static float q(int i, int i2) {
        return ((i / i2) * 0.30769226f) + 1.0076923f;
    }

    public y() {
        this.yT = 1.0f;
        this.yU = 1.0f;
    }

    public y(y yVar) {
        this(yVar.name, yVar.yM, yVar.yN, yVar.numRows, yVar.numColumns, yVar.numFolderRows, yVar.numFolderColumns, yVar.minAllAppsPredictionColumns, yVar.yO, yVar.yP, yVar.yS, yVar.numHotseatIcons, yVar.defaultLayoutId, yVar.demoModeLayoutId);
    }

    y(String str, float f, float f2, int i, int i2, int i3, int i4, int i5, float f3, float f4, float f5, int i6, int i7, int i8) {
        this.yT = 1.0f;
        this.yU = 1.0f;
        this.name = str;
        this.yM = f;
        this.yN = f2;
        this.numRows = i;
        this.numColumns = i2;
        this.numFolderRows = i3;
        this.numFolderColumns = i4;
        this.minAllAppsPredictionColumns = i5;
        this.yO = f3;
        this.yP = f4;
        this.yS = f5;
        this.numHotseatIcons = i6;
        this.defaultLayoutId = i7;
        this.demoModeLayoutId = i8;
    }

    y(int i, String str, int i2, int i3, int i4, int i5, float f, float f2, float f3, int i6, int i7) {
        this.yT = 1.0f;
        this.yU = 1.0f;
        this.gridSizeId = i;
        this.name = str;
        this.numRows = i2;
        this.numColumns = i3;
        this.numFolderRows = i4;
        this.numFolderColumns = i5;
        this.yO = f;
        this.yP = f2;
        this.yS = f3;
        this.numHotseatIcons = i6;
        this.defaultLayoutId = i7;
    }

    @TargetApi(23)
    public y(Context context) {
        y yVar;
        this.yT = 1.0f;
        this.yU = 1.0f;
        Display defaultDisplay = ((WindowManager) context.getSystemService("window")).getDefaultDisplay();
        DisplayMetrics displayMetrics = new DisplayMetrics();
        defaultDisplay.getMetrics(displayMetrics);
        Point point = new Point();
        Point point2 = new Point();
        defaultDisplay.getCurrentSizeRange(point, point2);
        this.yZ = displayMetrics.densityDpi;
        this.yM = bf.a(Math.min(point.x, point.y), displayMetrics);
        this.yN = bf.a(Math.min(point2.x, point2.y), displayMetrics);
        ArrayList<y> P = P(context);
        int i = com.mimikko.common.utils.h.cv(context).getInt(com.mimikko.common.settings.b.bKW, 2);
        i = i <= 0 ? 2 : i;
        Iterator<y> it = P.iterator();
        while (true) {
            if (!it.hasNext()) {
                yVar = null;
                break;
            } else {
                yVar = it.next();
                if (i == yVar.gridSizeId) {
                    break;
                }
            }
        }
        if (yVar == null) {
            ArrayList<y> a = a(this.yM, this.yN, Q(context));
            b(this.yM, this.yN, a);
            yVar = a.get(0);
        }
        this.yT = r4.getInt(com.mimikko.common.settings.b.bKY, 100) / 100.0f;
        this.yT = this.yT <= 0.0f ? 1.0f : this.yT;
        this.yU = r4.getInt(com.mimikko.common.settings.b.bKZ, 100) / 100.0f;
        this.yU = this.yU > 0.0f ? this.yU : 1.0f;
        this.numRows = yVar.numRows;
        this.numColumns = yVar.numColumns;
        this.numHotseatIcons = yVar.numHotseatIcons;
        this.defaultLayoutId = yVar.defaultLayoutId;
        this.demoModeLayoutId = yVar.demoModeLayoutId;
        this.numFolderRows = yVar.numFolderRows;
        this.numFolderColumns = yVar.numFolderColumns;
        this.yO = yVar.yO;
        this.yP = yVar.yP > 0.0f ? yVar.yP : this.yO;
        this.yS = yVar.yS;
        this.yQ = (int) (bf.a(this.yO, displayMetrics) * this.yT);
        this.yR = Y(this.yQ);
        a(context, displayMetrics);
        Point point3 = new Point();
        defaultDisplay.getRealSize(point3);
        int min = Math.min(point3.x, point3.y);
        int max = Math.max(point3.x, point3.y);
        this.yV = new k(context, this, point, point2, max, min, true);
        this.yW = new k(context, this, point, point2, min, max, false);
        if (context.getResources().getConfiguration().smallestScreenWidthDp >= 720) {
            this.yX = new Point((int) (max * q(max, min)), max);
        } else {
            this.yX = new Point(Math.max(min * 2, max), max);
        }
        this.yY = new Point(min, max);
    }

    /* JADX WARN: Removed duplicated region for block: B:39:0x00a4  */
    /* JADX WARN: Removed duplicated region for block: B:50:? A[Catch: IOException | XmlPullParserException -> 0x00b4, IOException | XmlPullParserException -> 0x00b4, SYNTHETIC, TRY_LEAVE, TryCatch #2 {IOException | XmlPullParserException -> 0x00b4, blocks: (B:3:0x0005, B:12:0x0094, B:12:0x0094, B:43:0x00a6, B:43:0x00a6, B:40:0x00b0, B:40:0x00b0, B:48:0x00ac, B:48:0x00ac, B:41:0x00b3, B:41:0x00b3), top: B:2:0x0005 }] */
    @NonNull
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    ArrayList<y> P(Context context) {
        Throwable th;
        Throwable th2;
        ArrayList<y> arrayList = new ArrayList<>();
        try {
            XmlResourceParser xml = context.getResources().getXml(ba.t.custom_device_profiles);
            try {
                int depth = xml.getDepth();
                while (true) {
                    int next = xml.next();
                    if ((next != 3 || xml.getDepth() > depth) && next != 1) {
                        if (next == 2 && "profile".equals(xml.getName())) {
                            TypedArray obtainStyledAttributes = context.obtainStyledAttributes(Xml.asAttributeSet(xml), ba.s.InvariantDeviceProfile);
                            int i = obtainStyledAttributes.getInt(ba.s.InvariantDeviceProfile_gridSizeId, 0);
                            int i2 = obtainStyledAttributes.getInt(ba.s.InvariantDeviceProfile_numRows, 0);
                            int i3 = obtainStyledAttributes.getInt(ba.s.InvariantDeviceProfile_numColumns, 0);
                            float f = obtainStyledAttributes.getFloat(ba.s.InvariantDeviceProfile_iconDefSize, 0.0f);
                            arrayList.add(new y(i, obtainStyledAttributes.getString(ba.s.InvariantDeviceProfile_name), i2, i3, obtainStyledAttributes.getInt(ba.s.InvariantDeviceProfile_numFolderRows, i2), obtainStyledAttributes.getInt(ba.s.InvariantDeviceProfile_numFolderColumns, i3), f, obtainStyledAttributes.getFloat(ba.s.InvariantDeviceProfile_landscapeIconSize, f), obtainStyledAttributes.getFloat(ba.s.InvariantDeviceProfile_iconTextSize, 0.0f), obtainStyledAttributes.getInt(ba.s.InvariantDeviceProfile_numHotseatIcons, i3), obtainStyledAttributes.getResourceId(ba.s.InvariantDeviceProfile_defaultLayoutId, 0)));
                            obtainStyledAttributes.recycle();
                        }
                    }
                }
                if (xml != null) {
                    xml.close();
                }
                return arrayList;
            } catch (Throwable th3) {
                th = th3;
                th2 = null;
                if (xml != null) {
                }
            }
        } catch (IOException | XmlPullParserException e) {
            throw new RuntimeException(e);
        }
    }

    /* JADX WARN: Removed duplicated region for block: B:34:0x00bd  */
    /* JADX WARN: Removed duplicated region for block: B:45:? A[Catch: IOException | XmlPullParserException -> 0x00cd, IOException | XmlPullParserException -> 0x00cd, SYNTHETIC, TRY_LEAVE, TryCatch #4 {IOException | XmlPullParserException -> 0x00cd, blocks: (B:3:0x0005, B:12:0x00ad, B:12:0x00ad, B:38:0x00bf, B:38:0x00bf, B:35:0x00c9, B:35:0x00c9, B:43:0x00c5, B:43:0x00c5, B:36:0x00cc, B:36:0x00cc), top: B:2:0x0005 }] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    ArrayList<y> Q(Context context) {
        Throwable th;
        Throwable th2;
        ArrayList<y> arrayList = new ArrayList<>();
        try {
            XmlResourceParser xml = context.getResources().getXml(ba.t.device_profiles);
            try {
                int depth = xml.getDepth();
                while (true) {
                    int next = xml.next();
                    if ((next != 3 || xml.getDepth() > depth) && next != 1) {
                        if (next == 2 && "profile".equals(xml.getName())) {
                            TypedArray obtainStyledAttributes = context.obtainStyledAttributes(Xml.asAttributeSet(xml), ba.s.InvariantDeviceProfile);
                            int i = obtainStyledAttributes.getInt(ba.s.InvariantDeviceProfile_numRows, 0);
                            int i2 = obtainStyledAttributes.getInt(ba.s.InvariantDeviceProfile_numColumns, 0);
                            float f = obtainStyledAttributes.getFloat(ba.s.InvariantDeviceProfile_iconDefSize, 0.0f);
                            arrayList.add(new y(obtainStyledAttributes.getString(ba.s.InvariantDeviceProfile_name), obtainStyledAttributes.getFloat(ba.s.InvariantDeviceProfile_minWidthDps, 0.0f), obtainStyledAttributes.getFloat(ba.s.InvariantDeviceProfile_minHeightDps, 0.0f), i, i2, obtainStyledAttributes.getInt(ba.s.InvariantDeviceProfile_numFolderRows, i), obtainStyledAttributes.getInt(ba.s.InvariantDeviceProfile_numFolderColumns, i2), obtainStyledAttributes.getInt(ba.s.InvariantDeviceProfile_minAllAppsPredictionColumns, i2), f, obtainStyledAttributes.getFloat(ba.s.InvariantDeviceProfile_landscapeIconSize, f), obtainStyledAttributes.getFloat(ba.s.InvariantDeviceProfile_iconTextSize, 0.0f), obtainStyledAttributes.getInt(ba.s.InvariantDeviceProfile_numHotseatIcons, i2), obtainStyledAttributes.getResourceId(ba.s.InvariantDeviceProfile_defaultLayoutId, 0), obtainStyledAttributes.getResourceId(ba.s.InvariantDeviceProfile_demoModeLayoutId, 0)));
                            obtainStyledAttributes.recycle();
                        }
                    }
                }
                if (xml != null) {
                    xml.close();
                }
                return arrayList;
            } catch (Throwable th3) {
                try {
                    throw th3;
                } catch (Throwable th4) {
                    th = th3;
                    th2 = th4;
                    if (xml != null) {
                        throw th2;
                    }
                    if (th == null) {
                        xml.close();
                        throw th2;
                    }
                    try {
                        xml.close();
                        throw th2;
                    } catch (Throwable th5) {
                        th.addSuppressed(th5);
                        throw th2;
                    }
                }
            }
        } catch (IOException | XmlPullParserException e) {
            throw new RuntimeException(e);
        }
    }

    private int Y(int i) {
        int[] iArr = {120, 160, 213, bb.Iu, 320, 480, 640};
        int i2 = 640;
        for (int length = iArr.length - 1; length >= 0; length--) {
            if ((iArr[length] * yC) / 160.0f >= i) {
                i2 = iArr[length];
            }
        }
        return i2;
    }

    private void a(Context context, DisplayMetrics displayMetrics) {
        au b = au.b(context.getPackageManager());
        if (b != null) {
            b.a(this, displayMetrics);
        }
    }

    float dist(float f, float f2, float f3, float f4) {
        return (float) Math.hypot(f3 - f, f4 - f2);
    }

    ArrayList<y> a(final float f, final float f2, ArrayList<y> arrayList) {
        Collections.sort(arrayList, new Comparator<y>() { // from class: com.android.launcher3.y.1
            @Override // java.util.Comparator
            /* renamed from: a, reason: merged with bridge method [inline-methods] */
            public int compare(y yVar, y yVar2) {
                return Float.compare(y.this.dist(f, f2, yVar.yM, yVar.yN), y.this.dist(f, f2, yVar2.yM, yVar2.yN));
            }
        });
        return arrayList;
    }

    y b(float f, float f2, ArrayList<y> arrayList) {
        y yVar = arrayList.get(0);
        float f3 = 0.0f;
        if (dist(f, f2, yVar.yM, yVar.yN) == 0.0f) {
            return yVar;
        }
        y yVar2 = new y();
        for (int i = 0; i < arrayList.size() && i < yD; i++) {
            y yVar3 = new y(arrayList.get(i));
            float a = a(f, f2, yVar3.yM, yVar3.yN, yE);
            f3 += a;
            yVar2.a(yVar3.o(a));
        }
        return yVar2.o(1.0f / f3);
    }

    private void a(y yVar) {
        this.yO += yVar.yO;
        this.yP += yVar.yP;
        this.yS += yVar.yS;
    }

    private y o(float f) {
        this.yO *= f;
        this.yP *= f;
        this.yS *= f;
        return this;
    }

    public int iP() {
        return this.numHotseatIcons / 2;
    }

    public boolean Z(int i) {
        return i == iP();
    }

    public k R(Context context) {
        return this.yW;
    }

    private float a(float f, float f2, float f3, float f4, float f5) {
        float dist = dist(f, f2, f3, f4);
        if (Float.compare(dist, 0.0f) == 0) {
            return Float.POSITIVE_INFINITY;
        }
        double d = yF;
        double pow = Math.pow(dist, f5);
        Double.isNaN(d);
        return (float) (d / pow);
    }
}
