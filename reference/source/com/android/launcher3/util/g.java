package com.android.launcher3.util;

import android.util.Log;
import android.view.View;
import com.android.launcher3.CellLayout;
import com.android.launcher3.ShortcutAndWidgetContainer;
import com.tencent.bugly.beta.tinker.TinkerReport;
import java.lang.reflect.Array;
import java.util.Arrays;

/* compiled from: FocusLogic.java */
/* loaded from: classes.dex */
public class g {
    private static final boolean DEBUG = false;
    private static final String TAG = "FocusLogic";
    public static final int amh = -1;
    public static final int ami = -2;
    public static final int amj = -3;
    public static final int amk = -4;
    public static final int aml = -5;
    public static final int amm = -6;
    public static final int amn = -7;
    public static final int amo = -8;
    public static final int amp = -9;
    public static final int amq = -10;
    public static final int amr = -11;
    public static final int ams = -1;
    public static final int amt = 100;

    private static int V(int i, int i2) {
        return i < i2 + (-1) ? -8 : -7;
    }

    public static boolean bE(int i) {
        return i == 21 || i == 22 || i == 19 || i == 20 || i == 122 || i == 123 || i == 92 || i == 93;
    }

    private static int bF(int i) {
        return i > 0 ? -3 : -6;
    }

    private static boolean e(int i, int i2, int i3, int i4) {
        return i >= 0 && i < i3 && i2 >= 0 && i2 < i4;
    }

    private static int sS() {
        return -6;
    }

    private static int sT() {
        return -7;
    }

    public static int a(int i, int[][] iArr, int i2, int i3, int i4, boolean z) {
        int a;
        int length = iArr == null ? -1 : iArr.length;
        int length2 = iArr == null ? -1 : iArr[0].length;
        switch (i) {
            case 19:
                return a(i2, length, length2, iArr, -1);
            case 20:
                return a(i2, length, length2, iArr, 1);
            case 21:
                a = a(i2, length, length2, iArr, -1, z);
                if (!z && a == -1 && i3 > 0) {
                    return -2;
                }
                if (z && a == -1 && i3 < i4 - 1) {
                    return -10;
                }
                break;
            case 22:
                a = a(i2, length, length2, iArr, 1, z);
                if (!z && a == -1 && i3 < i4 - 1) {
                    return -9;
                }
                if (z && a == -1 && i3 > 0) {
                    return -5;
                }
                break;
            case 92:
                return bF(i3);
            case 93:
                return V(i3, i4);
            case 122:
                return sS();
            case TinkerReport.KEY_APPLIED_DEXOPT_FORMAT /* 123 */:
                return sT();
            default:
                return -1;
        }
        return a;
    }

    private static int[][] U(int i, int i2) {
        int[][] iArr = (int[][]) Array.newInstance((Class<?>) int.class, i, i2);
        for (int i3 = 0; i3 < i; i3++) {
            Arrays.fill(iArr[i3], -1);
        }
        return iArr;
    }

    public static int[][] g(CellLayout cellLayout) {
        ShortcutAndWidgetContainer shortcutsAndWidgets = cellLayout.getShortcutsAndWidgets();
        int countX = cellLayout.getCountX();
        int countY = cellLayout.getCountY();
        boolean mq = shortcutsAndWidgets.mq();
        int[][] U = U(countX, countY);
        for (int i = 0; i < shortcutsAndWidgets.getChildCount(); i++) {
            View childAt = shortcutsAndWidgets.getChildAt(i);
            if (childAt.isFocusable()) {
                int i2 = ((CellLayout.LayoutParams) childAt.getLayoutParams()).tN;
                int i3 = ((CellLayout.LayoutParams) childAt.getLayoutParams()).tO;
                if (mq) {
                    i2 = (countX - i2) - 1;
                }
                U[i2][i3] = i;
            }
        }
        return U;
    }

    public static int[][] a(CellLayout cellLayout, CellLayout cellLayout2, com.android.launcher3.k kVar) {
        int countX;
        int countY;
        ShortcutAndWidgetContainer shortcutsAndWidgets = cellLayout.getShortcutsAndWidgets();
        ShortcutAndWidgetContainer shortcutsAndWidgets2 = cellLayout2.getShortcutsAndWidgets();
        boolean z = !kVar.ih();
        boolean z2 = !z ? cellLayout2.getCountY() <= cellLayout.getCountY() : cellLayout2.getCountX() <= cellLayout.getCountX();
        if (z) {
            countX = cellLayout2.getCountX();
            countY = cellLayout.getCountY() + cellLayout2.getCountY();
        } else {
            countX = cellLayout.getCountX() + cellLayout2.getCountX();
            countY = cellLayout2.getCountY();
        }
        int[][] U = U(countX, countY);
        if (z2) {
            int iP = kVar.uT.iP();
            if (z) {
                for (int i = 0; i < countY; i++) {
                    U[iP][i] = -11;
                }
            } else {
                for (int i2 = 0; i2 < countX; i2++) {
                    U[i2][iP] = -11;
                }
            }
        }
        for (int i3 = 0; i3 < shortcutsAndWidgets.getChildCount(); i3++) {
            View childAt = shortcutsAndWidgets.getChildAt(i3);
            if (childAt.isFocusable()) {
                int i4 = ((CellLayout.LayoutParams) childAt.getLayoutParams()).tN;
                int i5 = ((CellLayout.LayoutParams) childAt.getLayoutParams()).tO;
                if (z2) {
                    int iP2 = kVar.uT.iP();
                    if (z && i4 >= iP2) {
                        i4++;
                    }
                    if (!z && i5 >= iP2) {
                        i5++;
                    }
                }
                U[i4][i5] = i3;
            }
        }
        for (int childCount = shortcutsAndWidgets2.getChildCount() - 1; childCount >= 0; childCount--) {
            if (z) {
                U[((CellLayout.LayoutParams) shortcutsAndWidgets2.getChildAt(childCount).getLayoutParams()).tN][cellLayout.getCountY()] = shortcutsAndWidgets.getChildCount() + childCount;
            } else {
                U[cellLayout.getCountX()][((CellLayout.LayoutParams) shortcutsAndWidgets2.getChildAt(childCount).getLayoutParams()).tO] = shortcutsAndWidgets.getChildCount() + childCount;
            }
        }
        return U;
    }

    public static int[][] c(CellLayout cellLayout, int i, int i2) {
        ShortcutAndWidgetContainer shortcutsAndWidgets = cellLayout.getShortcutsAndWidgets();
        int[][] U = U(cellLayout.getCountX() + 1, cellLayout.getCountY());
        for (int i3 = 0; i3 < shortcutsAndWidgets.getChildCount(); i3++) {
            View childAt = shortcutsAndWidgets.getChildAt(i3);
            if (childAt.isFocusable()) {
                int i4 = ((CellLayout.LayoutParams) childAt.getLayoutParams()).tN;
                int i5 = ((CellLayout.LayoutParams) childAt.getLayoutParams()).tO;
                if (i < 0) {
                    U[i4 - i][i5] = i3;
                } else {
                    U[i4][i5] = i3;
                }
            }
        }
        if (i < 0) {
            U[0][i2] = 100;
        } else {
            U[i][i2] = 100;
        }
        return U;
    }

    private static int a(int i, int i2, int i3, int[][] iArr, int i4, boolean z) {
        if (iArr == null) {
            throw new IllegalStateException("Dpad navigation requires a matrix.");
        }
        int i5 = 0;
        int i6 = -1;
        int i7 = -1;
        while (i5 < i2) {
            int i8 = i7;
            int i9 = i6;
            for (int i10 = 0; i10 < i3; i10++) {
                if (iArr[i5][i10] == i) {
                    i9 = i5;
                    i8 = i10;
                }
            }
            i5++;
            i6 = i9;
            i7 = i8;
        }
        int i11 = i6 + i4;
        int i12 = -1;
        while (i11 >= 0 && i11 < i2) {
            i12 = a(i11, i7, i2, i3, iArr);
            if (i12 != -1 && i12 != -11) {
                return i12;
            }
            i11 += i4;
        }
        int i13 = i12;
        boolean z2 = false;
        boolean z3 = false;
        for (int i14 = 1; i14 < i3; i14++) {
            int i15 = i14 * i4;
            int i16 = i7 + i15;
            int i17 = i7 - i15;
            int i18 = i15 + i6;
            if (a(i18, i16, i2, i3, iArr) == -11) {
                z2 = true;
            }
            if (a(i18, i17, i2, i3, iArr) == -11) {
                z3 = true;
            }
            while (i18 >= 0 && i18 < i2) {
                int a = a(i18, ((!z2 || i18 >= i2 + (-1)) ? 0 : i4) + i16, i2, i3, iArr);
                if (a != -1) {
                    return a;
                }
                i13 = a(i18, ((!z3 || i18 >= i2 + (-1)) ? 0 : -i4) + i17, i2, i3, iArr);
                if (i13 != -1) {
                    return i13;
                }
                i18 += i4;
            }
        }
        return i == 100 ? z ? i4 < 0 ? -8 : -4 : i4 < 0 ? -4 : -8 : i13;
    }

    private static int a(int i, int i2, int i3, int[][] iArr, int i4) {
        if (iArr == null) {
            throw new IllegalStateException("Dpad navigation requires a matrix.");
        }
        int i5 = 0;
        int i6 = -1;
        int i7 = -1;
        while (i5 < i2) {
            int i8 = i7;
            int i9 = i6;
            for (int i10 = 0; i10 < i3; i10++) {
                if (iArr[i5][i10] == i) {
                    i8 = i5;
                    i9 = i10;
                }
            }
            i5++;
            i6 = i9;
            i7 = i8;
        }
        int i11 = i6 + i4;
        int i12 = -1;
        while (i11 >= 0 && i11 < i3 && i11 >= 0) {
            i12 = a(i7, i11, i2, i3, iArr);
            if (i12 != -1 && i12 != -11) {
                return i12;
            }
            i11 += i4;
        }
        int i13 = i12;
        boolean z = false;
        boolean z2 = false;
        for (int i14 = 1; i14 < i2; i14++) {
            int i15 = i14 * i4;
            int i16 = i7 + i15;
            int i17 = i7 - i15;
            int i18 = i15 + i6;
            if (a(i16, i18, i2, i3, iArr) == -11) {
                z = true;
            }
            if (a(i17, i18, i2, i3, iArr) == -11) {
                z2 = true;
            }
            while (i18 >= 0 && i18 < i3) {
                int a = a(((!z || i18 >= i3 + (-1)) ? 0 : i4) + i16, i18, i2, i3, iArr);
                if (a != -1) {
                    return a;
                }
                i13 = a(((!z2 || i18 >= i3 + (-1)) ? 0 : -i4) + i17, i18, i2, i3, iArr);
                if (i13 != -1) {
                    return i13;
                }
                i18 += i4;
            }
        }
        return i13;
    }

    private static int a(int i, int i2, int i3, int i4, int[][] iArr) {
        if (!e(i, i2, i3, i4) || iArr[i][i2] == -1) {
            return -1;
        }
        return iArr[i][i2];
    }

    private static String bG(int i) {
        switch (i) {
            case -11:
                return "ALL_APPS_COLUMN";
            case amq /* -10 */:
            case -5:
            default:
                return Integer.toString(i);
            case amp /* -9 */:
                return "NEXT_PAGE_LEFT_COLUMN";
            case amo /* -8 */:
                return "NEXT_PAGE_FIRST";
            case amn /* -7 */:
                return "CURRENT_PAGE_LAST";
            case -6:
                return "CURRENT_PAGE_FIRST";
            case -4:
                return "PREVIOUS_PAGE_LAST";
            case -3:
                return "PREVIOUS_PAGE_FIRST";
            case -2:
                return "PREVIOUS_PAGE_RIGHT_COLUMN";
            case -1:
                return "NOOP";
        }
    }

    private static void a(int[][] iArr) {
        Log.v(TAG, "\tprintMap:");
        int length = iArr[0].length;
        for (int i = 0; i < length; i++) {
            String str = "\t\t";
            for (int[] iArr2 : iArr) {
                str = str + String.format("%3d", Integer.valueOf(iArr2[i]));
            }
            Log.v(TAG, str);
        }
    }

    public static View a(ShortcutAndWidgetContainer shortcutAndWidgetContainer, View view, int i) {
        int i2 = ((CellLayout.LayoutParams) view.getLayoutParams()).tO;
        for (int countX = (i == -9) ^ shortcutAndWidgetContainer.mq() ? 0 : ((CellLayout) shortcutAndWidgetContainer.getParent()).getCountX() - 1; countX >= 0; countX--) {
            for (int i3 = i2; i3 >= 0; i3--) {
                View i4 = shortcutAndWidgetContainer.i(countX, i3);
                if (i4 != null) {
                    return i4;
                }
            }
        }
        return null;
    }
}
