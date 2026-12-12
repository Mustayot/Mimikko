/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.vq
 * 原始类名 : MovieFragmentBox
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali   ->   decoded/smali/def/vq.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import def.SampleDependencyTypeBox;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;

/* compiled from: MovieFragmentBox.java */
/* loaded from: classes.dex */
public class MovieFragmentBox extends AbstractContainerBox {
    public static final String TYPE = "moof";

    public vq() {
        super(TYPE);
    }

    public List<Long> a(uj ujVar) {
        ArrayList arrayList = new ArrayList();
        Iterator<uj.a> it = ujVar.Cg().iterator();
        long j = 1;
        while (it.hasNext()) {
            if (it.next().De() == 2) {
                arrayList.add(Long.valueOf(j));
            }
            j++;
        }
        return arrayList;
    }

    public int getTrackCount() {
        return a(vy.class, false).size();
    }

    public long[] CH() {
        List a = a(vy.class, false);
        long[] jArr = new long[a.size()];
        for (int i = 0; i < a.size(); i++) {
            jArr[i] = ((vy) a.get(i)).EA().DK();
        }
        return jArr;
    }

    public List<vz> Em() {
        return a(vz.class, true);
    }

    public List<wb> En() {
        return a(wb.class, true);
    }

    public aap Eo() {
        return this.aND;
    }
}
