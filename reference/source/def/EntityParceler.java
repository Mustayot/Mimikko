/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bor
 * 原始类名 : EntityParceler
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bor.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.os.Parcel;
import android.os.Parcelable;
import DoubleSupplier.requery.proxy.PropertyState;

/* compiled from: EntityParceler.java */
/* loaded from: classes3.dex */
public class EntityParceler<T> {
    private final io.requery.meta.r<T> dCW;

    public bor(io.requery.meta.r<T> rVar) {
        this.dCW = rVar;
    }

    public T M(Parcel parcel) {
        T t = this.dCW.aHi().get();
        io.requery.proxy.i<T> apply = this.dCW.aHj().apply(t);
        for (io.requery.meta.a<T, ?> aVar : this.dCW.getAttributes()) {
            if (!aVar.aGO()) {
                Class<?> aGr = aVar.aGr();
                Object obj = null;
                if (aGr.isEnum()) {
                    String str = (String) parcel.readValue(getClass().getClassLoader());
                    if (str != null) {
                        obj = Enum.valueOf(aGr, str);
                    }
                } else if (aGr.isArray()) {
                    int readInt = parcel.readInt();
                    if (readInt >= 0) {
                        try {
                            Parcelable.Creator<T> creator = (Parcelable.Creator) aGr.getField("CREATOR").get(null);
                            obj = creator.newArray(readInt);
                            parcel.readTypedArray(obj, creator);
                        } catch (Exception e) {
                            throw new RuntimeException(e);
                        }
                    }
                } else {
                    obj = parcel.readValue(getClass().getClassLoader());
                }
                PropertyState propertyState = PropertyState.LOADED;
                if (!this.dCW.aHc()) {
                    propertyState = PropertyState.valueOf(parcel.readString());
                }
                apply.setObject(aVar, obj, propertyState);
            }
        }
        return t;
    }

    public void a(T t, Parcel parcel) {
        io.requery.proxy.i apply = this.dCW.aHj().apply(t);
        for (io.requery.meta.a<T, ?> aVar : this.dCW.getAttributes()) {
            if (!aVar.aGO()) {
                Object a = apply.a((io.requery.meta.a<E, Object>) aVar, false);
                Class<?> aGr = aVar.aGr();
                if (aGr.isArray()) {
                    Parcelable[] parcelableArr = (Parcelable[]) a;
                    if (parcelableArr == null) {
                        parcel.writeInt(-1);
                    } else {
                        parcel.writeInt(parcelableArr.length);
                        parcel.writeTypedArray(parcelableArr, 0);
                    }
                } else {
                    if (aGr.isEnum() && a != null) {
                        a = a.toString();
                    }
                    parcel.writeValue(a);
                }
                if (!this.dCW.aHc()) {
                    parcel.writeString(apply.l(aVar).toString());
                }
            }
        }
    }
}
