/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.atn
 * 原始类名 : JsonServiceImpl
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/atn.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.content.Context;
import java.lang.reflect.Type;

/* compiled from: JsonServiceImpl.java */
@ff(path = "/service/json")
/* loaded from: classes3.dex */
public class JsonServiceImpl implements SerializationService {
    private com.google.gson.e gson = null;

    @Override // def.fv
    public void init(Context context) {
        this.gson = new com.google.gson.e();
    }

    @Override // def.fq
    public <T> T c(String str, Class<T> cls) {
        return (T) this.gson.e(str, cls);
    }

    @Override // def.fq
    public String n(Object obj) {
        return this.gson.W(obj);
    }

    @Override // def.fq
    public <T> T b(String str, Type type) {
        return (T) this.gson.c(str, type);
    }
}
