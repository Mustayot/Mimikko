/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.agd
 * 原始类名 : CharCache
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/agd.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

/* compiled from: CharCache.java */
/* loaded from: classes3.dex */
public class CharCache {
    private char[] bmu;
    private int pos;

    public agd(int i) {
        this.bmu = new char[i];
    }

    public void append(String str) {
        char[] charArray = str.toCharArray();
        int length = this.bmu.length - this.pos;
        if (charArray.length < length) {
            length = charArray.length;
        }
        System.arraycopy(charArray, 0, this.bmu, this.pos, length);
        this.pos += length;
    }

    public String toString() {
        return new String(this.bmu, 0, this.pos);
    }

    public void clear() {
        this.pos = 0;
    }

    public void append(char c) {
        if (this.pos < this.bmu.length - 1) {
            this.bmu[this.pos] = c;
            this.pos++;
        }
    }

    public int length() {
        return this.pos;
    }
}
