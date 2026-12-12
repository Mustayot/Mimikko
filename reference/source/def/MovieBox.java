/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.tz
 * 原始类名 : MovieBox
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali   ->   decoded/smali/def/tz.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import java.util.List;

/* compiled from: MovieBox.java */
/* loaded from: classes.dex */
public class MovieBox extends AbstractContainerBox {
    public static final String TYPE = "moov";

    public tz() {
        super(TYPE);
    }

    public int getTrackCount() {
        return G(ux.class).size();
    }

    public long[] CH() {
        List G = G(ux.class);
        long[] jArr = new long[G.size()];
        for (int i = 0; i < G.size(); i++) {
            jArr[i] = ((ux) G.get(i)).DI().DK();
        }
        return jArr;
    }

    public ua CI() {
        for (sv svVar : Ch()) {
            if (svVar instanceof MovieHeaderBox) {
                return (ua) svVar;
            }
        }
        return null;
    }
}
