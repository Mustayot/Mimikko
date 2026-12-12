/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.cly
 * 原始类名 : SkinCompatUserThemeManager
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/cly.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.content.Context;
import android.content.res.ColorStateList;
import android.content.res.Resources;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.Matrix;
import android.graphics.drawable.BitmapDrawable;
import android.graphics.drawable.Drawable;
import android.support.annotation.ColorRes;
import android.support.annotation.DrawableRes;
import android.text.TextUtils;
import java.io.File;
import java.lang.ref.WeakReference;
import java.util.HashMap;
import java.util.Iterator;
import java.util.WeakHashMap;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;

/* compiled from: SkinCompatUserThemeManager.java */
/* loaded from: classes3.dex */
public class SkinCompatUserThemeManager {
    private static final String TAG = "SkinCompatUserThemeManager";
    private static final String ehf = "type";
    private static final String ehg = "color";
    private static final String ehh = "drawable";
    private static final String ehi = "drawableName";
    private static final String ehj = "drawablePathAndAngle";
    private static cly ehk = new SkinCompatUserThemeManager();
    private boolean eho;
    private boolean ehq;
    private final HashMap<String, clt> ehl = new HashMap<>();
    private final Object ehm = new Object();
    private final WeakHashMap<Integer, WeakReference<ColorStateList>> ehn = new WeakHashMap<>();
    private final HashMap<String, String> ehp = new HashMap<>();
    private final Object egU = new Object();
    private final WeakHashMap<Integer, WeakReference<Drawable>> mDrawableCaches = new WeakHashMap<>();

    private cly() {
        try {
            bbO();
        } catch (JSONException e) {
            this.ehl.clear();
            this.ehp.clear();
            if (cmq.DEBUG) {
                cmq.i(TAG, "startLoadFromSharedPreferences error: " + e);
            }
        }
    }

    private void bbO() throws JSONException {
        String bcp = cmp.bcm().bcp();
        if (TextUtils.isEmpty(bcp)) {
            return;
        }
        JSONArray jSONArray = new JSONArray(bcp);
        if (cmq.DEBUG) {
            cmq.i(TAG, "startLoadFromSharedPreferences: " + jSONArray.toString());
        }
        int length = jSONArray.length();
        for (int i = 0; i < length; i++) {
            JSONObject jSONObject = jSONArray.getJSONObject(i);
            if (jSONObject.has("type")) {
                String string = jSONObject.getString("type");
                if ("color".equals(string)) {
                    clt o = clt.o(jSONObject);
                    if (o != null) {
                        this.ehl.put(o.colorName, o);
                    }
                } else if ("drawable".equals(string)) {
                    String string2 = jSONObject.getString(ehi);
                    String string3 = jSONObject.getString(ehj);
                    if (!TextUtils.isEmpty(string2) && !TextUtils.isEmpty(string3)) {
                        this.ehp.put(string2, string3);
                    }
                }
            }
        }
        this.eho = this.ehl.isEmpty();
        this.ehq = this.ehp.isEmpty();
    }

    public void apply() {
        JSONArray jSONArray = new JSONArray();
        Iterator<String> it = this.ehl.keySet().iterator();
        while (it.hasNext()) {
            clt cltVar = this.ehl.get(it.next());
            if (cltVar != null) {
                try {
                    jSONArray.put(clt.a(cltVar).putOpt("type", "color"));
                } catch (JSONException e) {
                    e.printStackTrace();
                }
            }
        }
        for (String str : this.ehp.keySet()) {
            try {
                jSONArray.put(new JSONObject().putOpt("type", "drawable").putOpt(ehi, str).putOpt(ehj, this.ehp.get(str)));
            } catch (JSONException e2) {
                e2.printStackTrace();
            }
        }
        if (cmq.DEBUG) {
            cmq.i(TAG, "Apply user theme: " + jSONArray.toString());
        }
        cmp.bcm().qr(jSONArray.toString()).bcq();
        clo.bbb().bcj();
    }

    public static cly bbP() {
        return ehk;
    }

    public void a(@ColorRes int i, clt cltVar) {
        String I = I(i, "color");
        if (TextUtils.isEmpty(I) || cltVar == null) {
            return;
        }
        cltVar.colorName = I;
        this.ehl.put(I, cltVar);
        tk(i);
        this.eho = false;
    }

    public void G(@ColorRes int i, String str) {
        if (clt.aY("colorDefault", str)) {
            String I = I(i, "color");
            if (TextUtils.isEmpty(I)) {
                return;
            }
            this.ehl.put(I, new ColorState(I, str));
            tk(i);
            this.eho = false;
        }
    }

    public void tg(@ColorRes int i) {
        String I = I(i, "color");
        if (TextUtils.isEmpty(I)) {
            return;
        }
        this.ehl.remove(I);
        tk(i);
        this.eho = this.ehl.isEmpty();
    }

    void qj(String str) {
        if (TextUtils.isEmpty(str)) {
            return;
        }
        this.ehl.remove(str);
        this.eho = this.ehl.isEmpty();
    }

    public clt qk(String str) {
        return this.ehl.get(str);
    }

    public clt th(@ColorRes int i) {
        String I = I(i, "color");
        if (TextUtils.isEmpty(I)) {
            return null;
        }
        return this.ehl.get(I);
    }

    public ColorStateList getColorStateList(@ColorRes int i) {
        clt cltVar;
        ColorStateList tj = tj(i);
        if (tj == null) {
            String I = I(i, "color");
            if (!TextUtils.isEmpty(I) && (cltVar = this.ehl.get(I)) != null && (tj = cltVar.bbF()) != null) {
                a(i, tj);
            }
        }
        return tj;
    }

    public void H(@DrawableRes int i, String str) {
        if (qn(str)) {
            String I = I(i, "drawable");
            if (TextUtils.isEmpty(I)) {
                return;
            }
            this.ehp.put(I, str + ":" + String.valueOf(cml.qo(str)));
            tm(i);
            this.ehq = false;
        }
    }

    public void b(@DrawableRes int i, String str, int i2) {
        if (qn(str)) {
            String I = I(i, "drawable");
            if (TextUtils.isEmpty(I)) {
                return;
            }
            this.ehp.put(I, str + ":" + String.valueOf(i2));
            tm(i);
            this.ehq = false;
        }
    }

    public void ti(@DrawableRes int i) {
        String I = I(i, "drawable");
        if (TextUtils.isEmpty(I)) {
            return;
        }
        this.ehp.remove(I);
        tm(i);
        this.ehq = this.ehp.isEmpty();
    }

    public String ql(String str) {
        String str2 = this.ehp.get(str);
        return !TextUtils.isEmpty(str2) ? str2.split(":")[0] : "";
    }

    public int qm(String str) {
        String str2 = this.ehp.get(str);
        if (TextUtils.isEmpty(str2)) {
            return 0;
        }
        String[] split = str2.split(":");
        if (split.length == 2) {
            return Integer.valueOf(split[1]).intValue();
        }
        return 0;
    }

    public Drawable getDrawable(@DrawableRes int i) {
        Drawable tl = tl(i);
        if (tl == null) {
            String I = I(i, "drawable");
            if (!TextUtils.isEmpty(I)) {
                String str = this.ehp.get(I);
                if (!TextUtils.isEmpty(str)) {
                    String[] split = str.split(":");
                    String str2 = split[0];
                    int intValue = split.length == 2 ? Integer.valueOf(split[1]).intValue() : 0;
                    if (qn(str2)) {
                        if (intValue == 0) {
                            tl = Drawable.createFromPath(str2);
                        } else {
                            Matrix matrix = new Matrix();
                            matrix.postRotate(intValue);
                            Bitmap decodeFile = BitmapFactory.decodeFile(str2);
                            tl = new BitmapDrawable((Resources) null, Bitmap.createBitmap(decodeFile, 0, 0, decodeFile.getWidth(), decodeFile.getHeight(), matrix, true));
                        }
                        if (tl != null) {
                            b(i, tl);
                        }
                    }
                }
            }
        }
        return tl;
    }

    public void bbQ() {
        this.ehl.clear();
        bbU();
        this.eho = true;
        apply();
    }

    public void bbR() {
        this.ehp.clear();
        bbV();
        this.ehq = true;
        apply();
    }

    boolean bbS() {
        return this.eho;
    }

    boolean bbT() {
        return this.ehq;
    }

    void bbJ() {
        bbU();
        bbV();
    }

    private void bbU() {
        synchronized (this.ehm) {
            this.ehn.clear();
        }
    }

    private void bbV() {
        synchronized (this.egU) {
            this.mDrawableCaches.clear();
        }
    }

    private ColorStateList tj(@ColorRes int i) {
        synchronized (this.ehm) {
            WeakReference<ColorStateList> weakReference = this.ehn.get(Integer.valueOf(i));
            if (weakReference != null) {
                ColorStateList colorStateList = weakReference.get();
                if (colorStateList != null) {
                    return colorStateList;
                }
                this.ehn.remove(Integer.valueOf(i));
            }
            return null;
        }
    }

    private void a(@ColorRes int i, ColorStateList colorStateList) {
        if (colorStateList != null) {
            synchronized (this.ehm) {
                this.ehn.put(Integer.valueOf(i), new WeakReference<>(colorStateList));
            }
        }
    }

    private void tk(@ColorRes int i) {
        synchronized (this.ehm) {
            this.ehn.remove(Integer.valueOf(i));
        }
    }

    private Drawable tl(@DrawableRes int i) {
        synchronized (this.egU) {
            WeakReference<Drawable> weakReference = this.mDrawableCaches.get(Integer.valueOf(i));
            if (weakReference != null) {
                Drawable drawable = weakReference.get();
                if (drawable != null) {
                    return drawable;
                }
                this.mDrawableCaches.remove(Integer.valueOf(i));
            }
            return null;
        }
    }

    private void b(@DrawableRes int i, Drawable drawable) {
        if (drawable != null) {
            synchronized (this.egU) {
                this.mDrawableCaches.put(Integer.valueOf(i), new WeakReference<>(drawable));
            }
        }
    }

    private void tm(@DrawableRes int i) {
        synchronized (this.egU) {
            this.mDrawableCaches.remove(Integer.valueOf(i));
        }
    }

    private String I(int i, String str) {
        Context context = clo.bbb().getContext();
        if (str.equalsIgnoreCase(context.getResources().getResourceTypeName(i))) {
            return context.getResources().getResourceEntryName(i);
        }
        return null;
    }

    private static boolean qn(String str) {
        boolean z = !TextUtils.isEmpty(str) && new File(str).exists();
        if (cmq.DEBUG && !z) {
            cmq.i(TAG, "Invalid drawable path : " + str);
        }
        return z;
    }
}
