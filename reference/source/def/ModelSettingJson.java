/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.auk
 * 原始类名 : ModelSettingJson
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/auk.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import def.bvh;
import java.io.InputStream;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.Map;

/* compiled from: ModelSettingJson.java */
/* loaded from: classes3.dex */
public class ModelSettingJson implements ModelSetting {
    private static final String ID = "id";
    public static final String MODEL = "model";
    private static final String NAME = "name";
    private static final String VALUE = "val";
    private static final String bPT = "textures";
    public static final String bPU = "hit_areas";
    public static final String bPV = "physics";
    public static final String bPW = "pose";
    private static final String bPX = "expressions";
    private static final String bPY = "mouthstates";
    private static final String bPZ = "motions";
    private static final String bQa = "sound";
    private static final String bQb = "fade_in";
    private static final String bQc = "fade_out";
    private static final String bQd = "file";
    private static final String bQe = "init_parts_visible";
    private static final String bQf = "init_param";
    private static final String bQg = "layout";
    private bvh.a bPS;

    public auk(InputStream inputStream) {
        this.bPS = bvh.aj(bvj.I(inputStream));
    }

    public boolean eV(String str) {
        return this.bPS.mT(bPZ).mT(str) != null;
    }

    public boolean u(String str, int i) {
        return this.bPS.mT(bPZ).mT(str).rl(i).mT(bQa) != null;
    }

    public boolean v(String str, int i) {
        return this.bPS.mT(bPZ).mT(str).rl(i).mT(bQb) != null;
    }

    public boolean w(String str, int i) {
        return this.bPS.mT(bPZ).mT(str).rl(i).mT(bQc) != null;
    }

    @Override // def.auj
    public String YC() {
        if (this.bPS.mT("name") == null) {
            return null;
        }
        return this.bPS.mT("name").toString();
    }

    @Override // def.auj
    public String YD() {
        if (this.bPS.mT("model") == null) {
            return null;
        }
        return this.bPS.mT("model").toString();
    }

    @Override // def.auj
    public int YE() {
        if (this.bPS.mT(bPT) == null) {
            return 0;
        }
        return this.bPS.mT(bPT).H(null).size();
    }

    @Override // def.auj
    public String jz(int i) {
        return this.bPS.mT(bPT).rl(i).toString();
    }

    @Override // def.auj
    public String YG() {
        if (this.bPS.mT(bPU) == null) {
            return null;
        }
        return this.bPS.mT(bPU).toString();
    }

    @Override // def.auj
    public String YH() {
        if (this.bPS.mT(bPV) == null) {
            return null;
        }
        return this.bPS.mT(bPV).toString();
    }

    @Override // def.auj
    public String YI() {
        if (this.bPS.mT(bPW) == null) {
            return null;
        }
        return this.bPS.mT(bPW).toString();
    }

    @Override // def.auj
    public int eU(String str) {
        if (eV(str)) {
            return this.bPS.mT(bPZ).mT(str).H(null).size();
        }
        return 0;
    }

    @Override // def.auj
    public String q(String str, int i) {
        if (eV(str)) {
            return this.bPS.mT(bPZ).mT(str).rl(i).mT(bQd).toString();
        }
        return null;
    }

    @Override // def.auj
    public String r(String str, int i) {
        if (u(str, i)) {
            return this.bPS.mT(bPZ).mT(str).rl(i).mT(bQa).toString();
        }
        return null;
    }

    @Override // def.auj
    public int s(String str, int i) {
        if (v(str, i)) {
            return this.bPS.mT(bPZ).mT(str).rl(i).mT(bQb).toInt();
        }
        return 1000;
    }

    @Override // def.auj
    public int t(String str, int i) {
        if (w(str, i)) {
            return this.bPS.mT(bPZ).mT(str).rl(i).mT(bQc).toInt();
        }
        return 1000;
    }

    @Override // def.auj
    public String[] YP() {
        if (this.bPS.mT(bPZ) == null) {
            return null;
        }
        Object[] array = this.bPS.mT(bPZ).w(null).keySet().toArray();
        if (array.length == 0) {
            return null;
        }
        String[] strArr = new String[array.length];
        for (int i = 0; i < strArr.length; i++) {
            strArr[i] = (String) array[i];
        }
        return strArr;
    }

    @Override // def.auj
    public boolean t(Map<String, Float> map) {
        if (this.bPS.mT(bQg) == null) {
            return false;
        }
        Map w = this.bPS.mT(bQg).w(null);
        String[] strArr = (String[]) w.keySet().toArray(new String[w.size()]);
        for (int i = 0; i < strArr.length; i++) {
            map.put(strArr[i], Float.valueOf(this.bPS.mT(bQg).mT(strArr[i]).aMi()));
        }
        return true;
    }

    @Override // def.auj
    public int YQ() {
        if (this.bPS.mT(bQf) == null) {
            return 0;
        }
        return this.bPS.mT(bQf).H(null).size();
    }

    @Override // def.auj
    public float jE(int i) {
        return this.bPS.mT(bQf).rl(i).mT(VALUE).aMi();
    }

    @Override // def.auj
    public String jF(int i) {
        return this.bPS.mT(bQf).rl(i).mT("id").toString();
    }

    @Override // def.auj
    public int YR() {
        if (this.bPS.mT(bQe) == null) {
            return 0;
        }
        return this.bPS.mT(bQe).H(null).size();
    }

    @Override // def.auj
    public float jG(int i) {
        return this.bPS.mT(bQe).rl(i).mT(VALUE).aMi();
    }

    @Override // def.auj
    public String jH(int i) {
        return this.bPS.mT(bQe).rl(i).mT("id").toString();
    }

    @Override // def.auj
    public int YJ() {
        if (this.bPS.mT(bPX) == null) {
            return 0;
        }
        return this.bPS.mT(bPX).H(null).size();
    }

    @Override // def.auj
    public String jA(int i) {
        return this.bPS.mT(bPX).rl(i).mT(bQd).toString();
    }

    @Override // def.auj
    public String jB(int i) {
        return this.bPS.mT(bPX).rl(i).mT("name").toString();
    }

    @Override // def.auj
    public int YM() {
        if (this.bPS.mT(bPY) == null) {
            return 0;
        }
        return this.bPS.mT(bPY).H(null).size();
    }

    @Override // def.auj
    public String jC(int i) {
        return this.bPS.mT(bPY).rl(i).mT(bQd).toString();
    }

    @Override // def.auj
    public String jD(int i) {
        return this.bPS.mT(bPY).rl(i).mT("name").toString();
    }

    @Override // def.auj
    public String[] YF() {
        String[] strArr = new String[YE()];
        for (int i = 0; i < strArr.length; i++) {
            strArr[i] = jz(i);
        }
        return strArr;
    }

    @Override // def.auj
    public String[] YK() {
        String[] strArr = new String[YJ()];
        for (int i = 0; i < strArr.length; i++) {
            strArr[i] = jA(i);
        }
        return strArr;
    }

    @Override // def.auj
    public String[] YL() {
        String[] strArr = new String[YJ()];
        for (int i = 0; i < strArr.length; i++) {
            strArr[i] = jB(i);
        }
        return strArr;
    }

    @Override // def.auj
    public String[] YN() {
        String[] strArr = new String[YM()];
        for (int i = 0; i < strArr.length; i++) {
            strArr[i] = jC(i);
        }
        return strArr;
    }

    @Override // def.auj
    public String[] YO() {
        String[] strArr = new String[YM()];
        for (int i = 0; i < strArr.length; i++) {
            strArr[i] = jD(i);
        }
        return strArr;
    }

    @Override // def.auj
    public String[] YS() {
        if (this.bPS.mT(bPZ) == null) {
            return null;
        }
        ArrayList arrayList = new ArrayList();
        Iterator it = this.bPS.mT(bPZ).w(null).entrySet().iterator();
        while (true) {
            if (it.hasNext()) {
                ArrayList H = ((bvh.a) ((Map.Entry) it.next()).getValue()).H(null);
                for (int i = 0; i < H.size(); i++) {
                    bvh.a mT = ((bvh.a) H.get(i)).mT(bQa);
                    if (mT != null) {
                        arrayList.add(mT.toString());
                    }
                }
            } else {
                return (String[]) arrayList.toArray(new String[0]);
            }
        }
    }
}
