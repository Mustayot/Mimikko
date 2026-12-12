/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.clt
 * 原始类名 : ColorState
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/clt.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.content.Context;
import android.content.res.ColorStateList;
import android.graphics.Color;
import android.support.annotation.ColorRes;
import android.text.TextUtils;
import java.util.ArrayList;
import org.json.JSONException;
import org.json.JSONObject;

/* compiled from: ColorState.java */
/* loaded from: classes3.dex */
public final class ColorState {
    private static final String TAG = "ColorState";
    String colorName;
    boolean egE;
    String egF;
    String egG;
    String egH;
    String egI;
    String egJ;
    String egK;
    String egL;
    String egM;
    String egN;
    String egO;
    String egP;
    String egQ;

    clt(String str, String str2, String str3, String str4, String str5, String str6, String str7, String str8, String str9, String str10, String str11, String str12) {
        this.egF = str;
        this.egG = str2;
        this.egH = str3;
        this.egI = str4;
        this.egJ = str5;
        this.egK = str6;
        this.egL = str7;
        this.egM = str8;
        this.egN = str9;
        this.egO = str10;
        this.egP = str11;
        this.egQ = str12;
        this.egE = TextUtils.isEmpty(str) && TextUtils.isEmpty(str2) && TextUtils.isEmpty(str3) && TextUtils.isEmpty(str4) && TextUtils.isEmpty(str5) && TextUtils.isEmpty(str6) && TextUtils.isEmpty(str7) && TextUtils.isEmpty(str8) && TextUtils.isEmpty(str9) && TextUtils.isEmpty(str10) && TextUtils.isEmpty(str11);
        if (this.egE && !str12.startsWith(bkm.dbu)) {
            throw new SkinCompatException("Default color cannot be a reference, when only default color is available!");
        }
    }

    clt(String str, String str2) {
        this.colorName = str;
        this.egQ = str2;
        this.egE = true;
        if (!str2.startsWith(bkm.dbu)) {
            throw new SkinCompatException("Default color cannot be a reference, when only default color is available!");
        }
    }

    public boolean bbs() {
        return this.egE;
    }

    public String getColorName() {
        return this.colorName;
    }

    public String bbt() {
        return this.egF;
    }

    public String bbu() {
        return this.egG;
    }

    public String bbv() {
        return this.egH;
    }

    public String bbw() {
        return this.egI;
    }

    public String bbx() {
        return this.egJ;
    }

    public String bby() {
        return this.egK;
    }

    public String bbz() {
        return this.egL;
    }

    public String bbA() {
        return this.egM;
    }

    public String bbB() {
        return this.egN;
    }

    public String bbC() {
        return this.egO;
    }

    public String bbD() {
        return this.egP;
    }

    public String bbE() {
        return this.egQ;
    }

    ColorStateList bbF() {
        if (this.egE) {
            return ColorStateList.valueOf(Color.parseColor(this.egQ));
        }
        return bbG();
    }

    /* JADX WARN: Removed duplicated region for block: B:104:0x003a A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:27:0x01ba A[Catch: Exception -> 0x01ef, TryCatch #1 {Exception -> 0x01ef, blocks: (B:25:0x01ae, B:27:0x01ba, B:28:0x01cc, B:30:0x01d2, B:32:0x01e9), top: B:24:0x01ae }] */
    /* JADX WARN: Removed duplicated region for block: B:30:0x01d2 A[Catch: Exception -> 0x01ef, LOOP:0: B:29:0x01d0->B:30:0x01d2, LOOP_END, TryCatch #1 {Exception -> 0x01ef, blocks: (B:25:0x01ae, B:27:0x01ba, B:28:0x01cc, B:30:0x01d2, B:32:0x01e9), top: B:24:0x01ae }] */
    /* JADX WARN: Removed duplicated region for block: B:41:0x0190 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:48:0x016a A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:55:0x0144 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:62:0x011e A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:69:0x00f8 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:76:0x00d2 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:83:0x00ac A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:90:0x0086 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:97:0x0060 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    private ColorStateList bbG() {
        String pW;
        int i;
        String pW2;
        ArrayList arrayList = new ArrayList();
        ArrayList arrayList2 = new ArrayList();
        try {
            if (!TextUtils.isEmpty(this.egF)) {
                try {
                    pW = pW(this.egF);
                } catch (Exception unused) {
                }
                if (!TextUtils.isEmpty(pW)) {
                    int parseColor = Color.parseColor(pW);
                    arrayList.add(clx.WINDOW_FOCUSED_STATE_SET);
                    arrayList2.add(Integer.valueOf(parseColor));
                    i = 1;
                    if (!TextUtils.isEmpty(this.egG)) {
                        try {
                            String pW3 = pW(this.egG);
                            if (!TextUtils.isEmpty(pW3)) {
                                int parseColor2 = Color.parseColor(pW3);
                                arrayList.add(clx.SELECTED_STATE_SET);
                                arrayList2.add(Integer.valueOf(parseColor2));
                                i++;
                            }
                        } catch (Exception unused2) {
                        }
                    }
                    if (!TextUtils.isEmpty(this.egH)) {
                        try {
                            String pW4 = pW(this.egH);
                            if (!TextUtils.isEmpty(pW4)) {
                                int parseColor3 = Color.parseColor(pW4);
                                arrayList.add(clx.FOCUSED_STATE_SET);
                                arrayList2.add(Integer.valueOf(parseColor3));
                                i++;
                            }
                        } catch (Exception unused3) {
                        }
                    }
                    if (!TextUtils.isEmpty(this.egI)) {
                        try {
                            String pW5 = pW(this.egI);
                            if (!TextUtils.isEmpty(pW5)) {
                                int parseColor4 = Color.parseColor(pW5);
                                arrayList.add(clx.ENABLED_STATE_SET);
                                arrayList2.add(Integer.valueOf(parseColor4));
                                i++;
                            }
                        } catch (Exception unused4) {
                        }
                    }
                    if (!TextUtils.isEmpty(this.egJ)) {
                        try {
                            String pW6 = pW(this.egJ);
                            if (!TextUtils.isEmpty(pW6)) {
                                int parseColor5 = Color.parseColor(pW6);
                                arrayList.add(clx.PRESSED_STATE_SET);
                                arrayList2.add(Integer.valueOf(parseColor5));
                                i++;
                            }
                        } catch (Exception unused5) {
                        }
                    }
                    if (!TextUtils.isEmpty(this.egK)) {
                        try {
                            String pW7 = pW(this.egK);
                            if (!TextUtils.isEmpty(pW7)) {
                                int parseColor6 = Color.parseColor(pW7);
                                arrayList.add(clx.CHECKED_STATE_SET);
                                arrayList2.add(Integer.valueOf(parseColor6));
                                i++;
                            }
                        } catch (Exception unused6) {
                        }
                    }
                    if (!TextUtils.isEmpty(this.egL)) {
                        try {
                            String pW8 = pW(this.egL);
                            if (!TextUtils.isEmpty(pW8)) {
                                int parseColor7 = Color.parseColor(pW8);
                                arrayList.add(clx.ACTIVATED_STATE_SET);
                                arrayList2.add(Integer.valueOf(parseColor7));
                                i++;
                            }
                        } catch (Exception unused7) {
                        }
                    }
                    if (!TextUtils.isEmpty(this.egM)) {
                        try {
                            String pW9 = pW(this.egM);
                            if (!TextUtils.isEmpty(pW9)) {
                                int parseColor8 = Color.parseColor(pW9);
                                arrayList.add(clx.egZ);
                                arrayList2.add(Integer.valueOf(parseColor8));
                                i++;
                            }
                        } catch (Exception unused8) {
                        }
                    }
                    if (!TextUtils.isEmpty(this.egN)) {
                        try {
                            String pW10 = pW(this.egN);
                            if (!TextUtils.isEmpty(pW10)) {
                                int parseColor9 = Color.parseColor(pW10);
                                arrayList.add(clx.HOVERED_STATE_SET);
                                arrayList2.add(Integer.valueOf(parseColor9));
                                i++;
                            }
                        } catch (Exception unused9) {
                        }
                    }
                    if (!TextUtils.isEmpty(this.egO)) {
                        try {
                            String pW11 = pW(this.egO);
                            if (!TextUtils.isEmpty(pW11)) {
                                int parseColor10 = Color.parseColor(pW11);
                                arrayList.add(clx.eha);
                                arrayList2.add(Integer.valueOf(parseColor10));
                                i++;
                            }
                        } catch (Exception unused10) {
                        }
                    }
                    if (!TextUtils.isEmpty(this.egP)) {
                        try {
                            String pW12 = pW(this.egP);
                            if (!TextUtils.isEmpty(pW12)) {
                                int parseColor11 = Color.parseColor(pW12);
                                arrayList.add(clx.ehb);
                                arrayList2.add(Integer.valueOf(parseColor11));
                                i++;
                            }
                        } catch (Exception unused11) {
                        }
                    }
                    pW2 = pW(this.egQ);
                    if (!TextUtils.isEmpty(pW2)) {
                        int parseColor12 = Color.parseColor(pW2);
                        arrayList.add(clx.EMPTY_STATE_SET);
                        arrayList2.add(Integer.valueOf(parseColor12));
                        i++;
                    }
                    int[][] iArr = new int[i][];
                    int[] iArr2 = new int[i];
                    for (int i2 = 0; i2 < i; i2++) {
                        iArr[i2] = (int[]) arrayList.get(i2);
                        iArr2[i2] = ((Integer) arrayList2.get(i2)).intValue();
                    }
                    return new ColorStateList(iArr, iArr2);
                }
            }
            pW2 = pW(this.egQ);
            if (!TextUtils.isEmpty(pW2)) {
            }
            int[][] iArr3 = new int[i][];
            int[] iArr22 = new int[i];
            while (i2 < i) {
            }
            return new ColorStateList(iArr3, iArr22);
        } catch (Exception unused12) {
            if (cmq.DEBUG) {
                cmq.i(TAG, this.colorName + " parse failure.");
            }
            cly.bbP().qj(this.colorName);
            return null;
        }
        i = 0;
        if (!TextUtils.isEmpty(this.egG)) {
        }
        if (!TextUtils.isEmpty(this.egH)) {
        }
        if (!TextUtils.isEmpty(this.egI)) {
        }
        if (!TextUtils.isEmpty(this.egJ)) {
        }
        if (!TextUtils.isEmpty(this.egK)) {
        }
        if (!TextUtils.isEmpty(this.egL)) {
        }
        if (!TextUtils.isEmpty(this.egM)) {
        }
        if (!TextUtils.isEmpty(this.egN)) {
        }
        if (!TextUtils.isEmpty(this.egO)) {
        }
        if (!TextUtils.isEmpty(this.egP)) {
        }
    }

    private String pW(String str) {
        if (str.startsWith(bkm.dbu)) {
            return str;
        }
        clt qk = cly.bbP().qk(str);
        if (qk == null) {
            return null;
        }
        if (qk.bbs()) {
            return qk.egQ;
        }
        if (!cmq.DEBUG) {
            return null;
        }
        cmq.i(TAG, str + " cannot reference " + qk.colorName);
        return null;
    }

    static boolean aY(String str, String str2) {
        boolean z = !TextUtils.isEmpty(str2) && (!str2.startsWith(bkm.dbu) || str2.length() == 7 || str2.length() == 9);
        if (cmq.DEBUG && !z) {
            cmq.i(TAG, "Invalid color -> " + str + ": " + str2);
        }
        return z;
    }

    static JSONObject a(clt cltVar) throws JSONException {
        JSONObject jSONObject = new JSONObject();
        if (cltVar.egE) {
            jSONObject.putOpt("colorName", cltVar.colorName).putOpt("colorDefault", cltVar.egQ).putOpt("onlyDefaultColor", Boolean.valueOf(cltVar.egE));
        } else {
            jSONObject.putOpt("colorName", cltVar.colorName).putOpt("colorWindowFocused", cltVar.egF).putOpt("colorSelected", cltVar.egG).putOpt("colorFocused", cltVar.egH).putOpt("colorEnabled", cltVar.egI).putOpt("colorPressed", cltVar.egJ).putOpt("colorChecked", cltVar.egK).putOpt("colorActivated", cltVar.egL).putOpt("colorAccelerated", cltVar.egM).putOpt("colorHovered", cltVar.egN).putOpt("colorDragCanAccept", cltVar.egO).putOpt("colorDragHovered", cltVar.egP).putOpt("colorDefault", cltVar.egQ).putOpt("onlyDefaultColor", Boolean.valueOf(cltVar.egE));
        }
        return jSONObject;
    }

    static clt o(JSONObject jSONObject) {
        if (!jSONObject.has("colorName") || !jSONObject.has("colorDefault") || !jSONObject.has("onlyDefaultColor")) {
            return null;
        }
        try {
            boolean z = jSONObject.getBoolean("onlyDefaultColor");
            String string = jSONObject.getString("colorName");
            String string2 = jSONObject.getString("colorDefault");
            if (z) {
                return new ColorState(string, string2);
            }
            a aVar = new R();
            aVar.qi(string2);
            if (jSONObject.has("colorWindowFocused")) {
                aVar.pX(jSONObject.getString("colorWindowFocused"));
            }
            if (jSONObject.has("colorSelected")) {
                aVar.pY(jSONObject.getString("colorSelected"));
            }
            if (jSONObject.has("colorFocused")) {
                aVar.pZ(jSONObject.getString("colorFocused"));
            }
            if (jSONObject.has("colorEnabled")) {
                aVar.qa(jSONObject.getString("colorEnabled"));
            }
            if (jSONObject.has("colorPressed")) {
                aVar.qc(jSONObject.getString("colorPressed"));
            }
            if (jSONObject.has("colorChecked")) {
                aVar.qb(jSONObject.getString("colorChecked"));
            }
            if (jSONObject.has("colorActivated")) {
                aVar.qd(jSONObject.getString("colorActivated"));
            }
            if (jSONObject.has("colorAccelerated")) {
                aVar.qe(jSONObject.getString("colorAccelerated"));
            }
            if (jSONObject.has("colorHovered")) {
                aVar.qf(jSONObject.getString("colorHovered"));
            }
            if (jSONObject.has("colorDragCanAccept")) {
                aVar.qg(jSONObject.getString("colorDragCanAccept"));
            }
            if (jSONObject.has("colorDragHovered")) {
                aVar.qh(jSONObject.getString("colorDragHovered"));
            }
            clt bbH = aVar.bbH();
            bbH.colorName = string;
            return bbH;
        } catch (JSONException e) {
            e.printStackTrace();
            return null;
        }
    }

    /* compiled from: ColorState.java */
    public static class R {
        String egF;
        String egG;
        String egH;
        String egI;
        String egJ;
        String egK;
        String egL;
        String egM;
        String egN;
        String egO;
        String egP;
        String egQ;

        public a() {
        }

        public a(clt cltVar) {
            this.egF = cltVar.egF;
            this.egG = cltVar.egG;
            this.egH = cltVar.egH;
            this.egI = cltVar.egI;
            this.egJ = cltVar.egJ;
            this.egK = cltVar.egK;
            this.egL = cltVar.egL;
            this.egM = cltVar.egM;
            this.egN = cltVar.egN;
            this.egO = cltVar.egO;
            this.egP = cltVar.egP;
            this.egQ = cltVar.egQ;
        }

        public a pX(String str) {
            if (clt.aY("colorWindowFocused", str)) {
                this.egF = str;
            }
            return this;
        }

        public a aa(Context context, @ColorRes int i) {
            this.egF = context.getResources().getResourceEntryName(i);
            return this;
        }

        public a pY(String str) {
            if (clt.aY("colorSelected", str)) {
                this.egG = str;
            }
            return this;
        }

        public a ab(Context context, @ColorRes int i) {
            this.egG = context.getResources().getResourceEntryName(i);
            return this;
        }

        public a pZ(String str) {
            if (clt.aY("colorFocused", str)) {
                this.egH = str;
            }
            return this;
        }

        public a ac(Context context, @ColorRes int i) {
            this.egH = context.getResources().getResourceEntryName(i);
            return this;
        }

        public a qa(String str) {
            if (clt.aY("colorEnabled", str)) {
                this.egI = str;
            }
            return this;
        }

        public a ad(Context context, @ColorRes int i) {
            this.egI = context.getResources().getResourceEntryName(i);
            return this;
        }

        public a qb(String str) {
            if (clt.aY("colorChecked", str)) {
                this.egK = str;
            }
            return this;
        }

        public a ae(Context context, @ColorRes int i) {
            this.egK = context.getResources().getResourceEntryName(i);
            return this;
        }

        public a qc(String str) {
            if (clt.aY("colorPressed", str)) {
                this.egJ = str;
            }
            return this;
        }

        public a af(Context context, @ColorRes int i) {
            this.egJ = context.getResources().getResourceEntryName(i);
            return this;
        }

        public a qd(String str) {
            if (clt.aY("colorActivated", str)) {
                this.egL = str;
            }
            return this;
        }

        public a ag(Context context, @ColorRes int i) {
            this.egL = context.getResources().getResourceEntryName(i);
            return this;
        }

        public a qe(String str) {
            if (clt.aY("colorAccelerated", str)) {
                this.egM = str;
            }
            return this;
        }

        public a ah(Context context, @ColorRes int i) {
            this.egM = context.getResources().getResourceEntryName(i);
            return this;
        }

        public a qf(String str) {
            if (clt.aY("colorHovered", str)) {
                this.egN = str;
            }
            return this;
        }

        public a ai(Context context, @ColorRes int i) {
            this.egN = context.getResources().getResourceEntryName(i);
            return this;
        }

        public a qg(String str) {
            if (clt.aY("colorDragCanAccept", str)) {
                this.egO = str;
            }
            return this;
        }

        public a aj(Context context, @ColorRes int i) {
            this.egO = context.getResources().getResourceEntryName(i);
            return this;
        }

        public a qh(String str) {
            if (clt.aY("colorDragHovered", str)) {
                this.egP = str;
            }
            return this;
        }

        public a ak(Context context, @ColorRes int i) {
            this.egP = context.getResources().getResourceEntryName(i);
            return this;
        }

        public a qi(String str) {
            if (clt.aY("colorDefault", str)) {
                this.egQ = str;
            }
            return this;
        }

        public a al(Context context, @ColorRes int i) {
            this.egQ = context.getResources().getResourceEntryName(i);
            return this;
        }

        public clt bbH() {
            if (TextUtils.isEmpty(this.egQ)) {
                throw new SkinCompatException("Default color can not empty!");
            }
            return new ColorState(this.egF, this.egG, this.egH, this.egI, this.egJ, this.egK, this.egL, this.egM, this.egN, this.egO, this.egP, this.egQ);
        }
    }
}
