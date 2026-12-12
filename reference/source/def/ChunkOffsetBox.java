/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.sx
 * 原始类名 : ChunkOffsetBox
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali   ->   decoded/smali/def/sx.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import def.JoinPoint;

/* compiled from: ChunkOffsetBox.java */
/* loaded from: classes.dex */
public abstract class ChunkOffsetBox extends AbstractFullBox {
    private static final /* synthetic */ cfr.b aKo = null;

    static {
        BT();
    }

    private static /* synthetic */ void BT() {
        chf chfVar = new Factory("ChunkOffsetBox.java", sx.class);
        aKo = chfVar.a(cfr.eaL, chfVar.b("1", "toString", "com.coremedia.iso.boxes.ChunkOffsetBox", "", "", "", "java.lang.String"), 18);
    }

    public abstract long[] BX();

    public abstract void e(long[] jArr);

    public sx(String str) {
        super(str);
    }

    public String toString() {
        aau.JG().a(chf.a(aKo, this, this));
        return String.valueOf(getClass().getSimpleName()) + "[entryCount=" + BX().length + "]";
    }
}
