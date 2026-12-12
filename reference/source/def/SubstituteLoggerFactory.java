/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.cla
 * 原始类名 : SubstituteLoggerFactory
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/cla.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.concurrent.LinkedBlockingQueue;

/* compiled from: SubstituteLoggerFactory.java */
/* loaded from: classes3.dex */
public class SubstituteLoggerFactory implements ILoggerFactory {
    boolean efQ = false;
    final Map<String, ckz> efR = new HashMap();
    final LinkedBlockingQueue<org.slf4j.event.d> efS = new LinkedBlockingQueue<>();

    @Override // def.cki
    public synchronized ckk pG(String str) {
        ckz ckzVar;
        ckzVar = this.efR.get(str);
        if (ckzVar == null) {
            ckzVar = new SubstituteLogger(str, this.efS, this.efQ);
            this.efR.put(str, ckzVar);
        }
        return ckzVar;
    }

    public List<String> getLoggerNames() {
        return new ArrayList(this.efR.keySet());
    }

    public List<ckz> baL() {
        return new ArrayList(this.efR.values());
    }

    public LinkedBlockingQueue<org.slf4j.event.d> baM() {
        return this.efS;
    }

    public void baN() {
        this.efQ = true;
    }

    public void clear() {
        this.efR.clear();
        this.efS.clear();
    }
}
