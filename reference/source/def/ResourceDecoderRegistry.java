/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.qh
 * 原始类名 : ResourceDecoderRegistry
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali   ->   decoded/smali/def/qh.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.support.annotation.NonNull;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.Iterator;
import java.util.List;
import java.util.Map;

/* compiled from: ResourceDecoderRegistry.java */
/* loaded from: classes.dex */
public class ResourceDecoderRegistry {
    private final List<String> aHx = new ArrayList();
    private final Map<String, List<a<?, ?>>> aHy = new HashMap();

    public synchronized void B(@NonNull List<String> list) {
        ArrayList<String> arrayList = new ArrayList(this.aHx);
        this.aHx.clear();
        this.aHx.addAll(list);
        for (String str : arrayList) {
            if (!list.contains(str)) {
                this.aHx.add(str);
            }
        }
    }

    @NonNull
    public synchronized <T, R> List<com.bumptech.glide.load.h<T, R>> h(@NonNull Class<T> cls, @NonNull Class<R> cls2) {
        ArrayList arrayList;
        arrayList = new ArrayList();
        Iterator<String> it = this.aHx.iterator();
        while (it.hasNext()) {
            List<a<?, ?>> list = this.aHy.get(it.next());
            if (list != null) {
                for (a<?, ?> aVar : list) {
                    if (aVar.d(cls, cls2)) {
                        arrayList.add(aVar.aEq);
                    }
                }
            }
        }
        return arrayList;
    }

    @NonNull
    public synchronized <T, R> List<Class<R>> i(@NonNull Class<T> cls, @NonNull Class<R> cls2) {
        ArrayList arrayList;
        arrayList = new ArrayList();
        Iterator<String> it = this.aHx.iterator();
        while (it.hasNext()) {
            List<a<?, ?>> list = this.aHy.get(it.next());
            if (list != null) {
                for (a<?, ?> aVar : list) {
                    if (aVar.d(cls, cls2) && !arrayList.contains(aVar.ayQ)) {
                        arrayList.add(aVar.ayQ);
                    }
                }
            }
        }
        return arrayList;
    }

    public synchronized <T, R> void a(@NonNull String str, @NonNull com.bumptech.glide.load.h<T, R> hVar, @NonNull Class<T> cls, @NonNull Class<R> cls2) {
        bd(str).add(new R<>(cls, cls2, hVar));
    }

    public synchronized <T, R> void b(@NonNull String str, @NonNull com.bumptech.glide.load.h<T, R> hVar, @NonNull Class<T> cls, @NonNull Class<R> cls2) {
        bd(str).add(0, new R<>(cls, cls2, hVar));
    }

    @NonNull
    private synchronized List<a<?, ?>> bd(@NonNull String str) {
        List<a<?, ?>> list;
        if (!this.aHx.contains(str)) {
            this.aHx.add(str);
        }
        list = this.aHy.get(str);
        if (list == null) {
            list = new ArrayList<>();
            this.aHy.put(str, list);
        }
        return list;
    }

    /* compiled from: ResourceDecoderRegistry.java */
    private static class R<T, R> {
        final com.bumptech.glide.load.h<T, R> aEq;
        final Class<R> ayQ;
        private final Class<T> dataClass;

        public a(@NonNull Class<T> cls, @NonNull Class<R> cls2, com.bumptech.glide.load.h<T, R> hVar) {
            this.dataClass = cls;
            this.ayQ = cls2;
            this.aEq = hVar;
        }

        public boolean d(@NonNull Class<?> cls, @NonNull Class<?> cls2) {
            return this.dataClass.isAssignableFrom(cls) && cls2.isAssignableFrom(this.ayQ);
        }
    }
}
