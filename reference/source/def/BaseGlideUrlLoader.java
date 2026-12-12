/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.oo
 * 原始类名 : BaseGlideUrlLoader
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali   ->   decoded/smali/def/oo.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.support.annotation.NonNull;
import android.support.annotation.Nullable;
import android.text.TextUtils;
import def.ModelLoader;
import java.io.InputStream;
import java.util.ArrayList;
import java.util.Collection;
import java.util.Collections;
import java.util.Iterator;
import java.util.List;

/* compiled from: BaseGlideUrlLoader.java */
/* loaded from: classes.dex */
public abstract class BaseGlideUrlLoader<Model> implements ModelLoader<Model, InputStream> {
    private final od<nw, InputStream> aEl;

    @Nullable
    private final oc<Model, nw> aEm;

    protected abstract String c(Model model, int i, int i2, com.bumptech.glide.load.g gVar);

    protected oo(od<nw, InputStream> odVar) {
        this(odVar, null);
    }

    protected oo(od<nw, InputStream> odVar, @Nullable oc<Model, nw> ocVar) {
        this.aEl = odVar;
        this.aEm = ocVar;
    }

    @Override // def.od
    @Nullable
    public od.a<InputStream> b(@NonNull Model model, int i, int i2, @NonNull com.bumptech.glide.load.g gVar) {
        nw c = this.aEm != null ? this.aEm.c(model, i, i2) : null;
        if (c == null) {
            String c2 = c(model, i, i2, gVar);
            if (TextUtils.isEmpty(c2)) {
                return null;
            }
            nw nwVar = new GlideUrl(c2, e(model, i, i2, gVar));
            if (this.aEm != null) {
                this.aEm.a(model, i, i2, nwVar);
            }
            c = nwVar;
        }
        List<String> d = d(model, i, i2, gVar);
        od.a<InputStream> b = this.aEl.b(c, i, i2, gVar);
        return (b == null || d.isEmpty()) ? b : new ModelLoader.a<>(b.ayH, b(d), b.aDP);
    }

    private static List<com.bumptech.glide.load.d> b(Collection<String> collection) {
        ArrayList arrayList = new ArrayList(collection.size());
        Iterator<String> it = collection.iterator();
        while (it.hasNext()) {
            arrayList.add(new GlideUrl(it.next()));
        }
        return arrayList;
    }

    protected List<String> d(Model model, int i, int i2, com.bumptech.glide.load.g gVar) {
        return Collections.emptyList();
    }

    @Nullable
    protected nx e(Model model, int i, int i2, com.bumptech.glide.load.g gVar) {
        return nx.aDD;
    }
}
