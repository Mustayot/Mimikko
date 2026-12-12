package com.android.launcher3.allapps.search;

import android.os.Handler;
import com.android.launcher3.allapps.e;
import com.android.launcher3.allapps.search.a;
import java.text.Collator;
import java.util.ArrayList;
import java.util.List;

/* compiled from: DefaultAppSearchAlgorithm.java */
/* loaded from: classes.dex */
public class b implements d {
    protected Handler QL = new Handler();
    private e QM;
    private List<com.android.launcher3.e> Qc;

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Removed duplicated region for block: B:29:0x0032 A[ORIG_RETURN, RETURN] */
    /* JADX WARN: Removed duplicated region for block: B:30:? A[RETURN, SYNTHETIC] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    private static boolean e(int i, int i2, int i3) {
        if (i2 != 0) {
            switch (i2) {
                case 12:
                case 13:
                case 14:
                    break;
                default:
                    if (i != 20) {
                        switch (i) {
                            case 1:
                                if (i3 == 1) {
                                    return true;
                                }
                                return i2 == 1;
                            case 2:
                                return i2 > 5 || i2 <= 0;
                            case 3:
                                if (i2 == 1) {
                                }
                                break;
                            default:
                                switch (i) {
                                    case 9:
                                    case 10:
                                    case 11:
                                        return (i2 == 9 || i2 == 10 || i2 == 11) ? false : true;
                                    default:
                                        switch (i) {
                                            case 24:
                                            case 25:
                                            case 26:
                                                break;
                                            default:
                                                return false;
                                        }
                                }
                        }
                    }
                    return true;
            }
        }
        return true;
    }

    public b(List<com.android.launcher3.e> list) {
        this.Qc = list;
    }

    public b(e eVar) {
        this.QM = eVar;
    }

    @Override // com.android.launcher3.allapps.search.d
    public void aG(boolean z) {
        if (z) {
            this.QL.removeCallbacksAndMessages(null);
        }
    }

    @Override // com.android.launcher3.allapps.search.d
    public void a(final String str, final a.InterfaceC0013a interfaceC0013a) {
        final ArrayList<com.android.launcher3.util.b> aF = aF(str);
        this.QL.post(new Runnable() { // from class: com.android.launcher3.allapps.search.b.1
            @Override // java.lang.Runnable
            public void run() {
                interfaceC0013a.e(str, aF);
            }
        });
    }

    private ArrayList<com.android.launcher3.util.b> aF(String str) {
        String lowerCase = str.toLowerCase();
        ArrayList<com.android.launcher3.util.b> arrayList = new ArrayList<>();
        a oA = a.oA();
        if (this.Qc == null || this.Qc.size() == 0) {
            this.Qc = this.QM.od();
        }
        for (com.android.launcher3.e eVar : this.Qc) {
            if (b(eVar, lowerCase, oA) || a(eVar, lowerCase)) {
                arrayList.add(eVar.gJ());
            }
        }
        return arrayList;
    }

    public static boolean a(com.android.launcher3.e eVar, String str, a aVar) {
        int length = str.length();
        String charSequence = eVar.title.toString();
        int length2 = charSequence.length();
        if (length2 < length || length <= 0) {
            return false;
        }
        int i = length2 - length;
        int type = Character.getType(charSequence.codePointAt(0));
        int i2 = 0;
        int i3 = 0;
        while (i2 <= i) {
            int type2 = i2 < length2 + (-1) ? Character.getType(charSequence.codePointAt(i2 + 1)) : 0;
            if (e(type, i3, type2) && aVar.matches(str, charSequence.substring(i2, i2 + length))) {
                return true;
            }
            i2++;
            i3 = type;
            type = type2;
        }
        return false;
    }

    public static boolean a(com.android.launcher3.e eVar, String str) {
        StringBuilder sb = new StringBuilder();
        int length = str.length();
        for (int i = 0; i < length; i++) {
            char charAt = str.charAt(i);
            if (charAt != ' ') {
                sb.append(charAt);
            }
        }
        String sb2 = sb.toString();
        int length2 = sb2.length();
        if (eVar.gO().length() < length2 || length2 <= 0) {
            return false;
        }
        return t(eVar.gO(), sb2);
    }

    public static boolean t(String str, String str2) {
        return str.contains(str2) || u(str, str2);
    }

    public static boolean u(String str, String str2) {
        int length = str2.length();
        char charAt = str2.charAt(0);
        int length2 = str.length();
        char c = charAt;
        int i = 0;
        for (int i2 = 0; i2 < length2; i2++) {
            if (str.charAt(i2) == c) {
                i++;
                if (i >= length) {
                    break;
                }
                c = str2.charAt(i);
            }
        }
        return i >= length;
    }

    public static boolean b(com.android.launcher3.e eVar, String str, a aVar) {
        int length = str.length();
        String charSequence = eVar.title.toString();
        int length2 = charSequence.length();
        if (length2 < length || length <= 0) {
            return false;
        }
        int i = length2 - length;
        for (int i2 = 0; i2 <= i; i2++) {
            if (aVar.matches(str, charSequence.substring(i2, i2 + length))) {
                return true;
            }
        }
        return false;
    }

    /* compiled from: DefaultAppSearchAlgorithm.java */
    public static class a {
        private static final char QR = 65535;
        private final Collator QS = Collator.getInstance();

        a() {
            this.QS.setStrength(0);
            this.QS.setDecomposition(1);
        }

        public boolean matches(String str, String str2) {
            switch (this.QS.compare(str, str2)) {
                case -1:
                    Collator collator = this.QS;
                    StringBuilder sb = new StringBuilder();
                    sb.append(str);
                    sb.append(QR);
                    return collator.compare(sb.toString(), str2) > -1;
                case 0:
                    return true;
                default:
                    return false;
            }
        }

        public static a oA() {
            return new a();
        }
    }
}
