/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.et
 * 原始类名 : AutowiredServiceImpl
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/et.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.content.Context;
import android.util.LruCache;
import java.util.ArrayList;
import java.util.List;

/* compiled from: AutowiredServiceImpl.java */
@ff(path = "/arouter/service/autowired")
/* loaded from: classes3.dex */
public class AutowiredServiceImpl implements AutowiredService {
    private LruCache<String, fz> ml;
    private List<String> mm;

    @Override // def.fv
    public void init(Context context) {
        this.ml = new LruCache<>(66);
        this.mm = new ArrayList();
    }

    @Override // def.fl
    public void l(Object obj) {
        String name = obj.getClass().getName();
        try {
            if (this.mm.contains(name)) {
                return;
            }
            fz fzVar = this.ml.get(name);
            if (fzVar == null) {
                fzVar = (fz) Class.forName(obj.getClass().getName() + gg.nA).getConstructor(new Class[0]).newInstance(new Object[0]);
            }
            fzVar.inject(obj);
            this.ml.put(name, fzVar);
        } catch (Exception unused) {
            this.mm.add(name);
        }
    }
}
