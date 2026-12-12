/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.aff
 * 原始类名 : ObjectDescriptorFactory
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/aff.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import java.io.IOException;
import java.lang.reflect.Modifier;
import java.nio.ByteBuffer;
import java.util.HashMap;
import java.util.HashSet;
import java.util.Map;
import java.util.logging.Level;
import java.util.logging.Logger;

/* compiled from: ObjectDescriptorFactory.java */
/* loaded from: classes3.dex */
public class ObjectDescriptorFactory {
    protected static Logger bjE = Logger.getLogger(aff.class.getName());
    protected static Map<Integer, Map<Integer, Class<? extends BaseDescriptor>>> blC = new HashMap();

    static {
        HashSet<Class<? extends BaseDescriptor>> hashSet = new HashSet();
        hashSet.add(aey.class);
        hashSet.add(afh.class);
        hashSet.add(aeu.class);
        hashSet.add(afb.class);
        hashSet.add(afe.class);
        hashSet.add(afg.class);
        hashSet.add(aet.class);
        hashSet.add(afc.class);
        hashSet.add(afa.class);
        hashSet.add(aex.class);
        for (Class<? extends BaseDescriptor> cls : hashSet) {
            aez aezVar = (aez) cls.getAnnotation(aez.class);
            int[] Nb = aezVar.Nb();
            int Nc = aezVar.Nc();
            Map<Integer, Class<? extends BaseDescriptor>> map = blC.get(Integer.valueOf(Nc));
            if (map == null) {
                map = new HashMap<>();
            }
            for (int i : Nb) {
                map.put(Integer.valueOf(i), cls);
            }
            blC.put(Integer.valueOf(Nc), map);
        }
    }

    public static aeu f(int i, ByteBuffer byteBuffer) throws IOException {
        aeu afiVar;
        int r = sm.r(byteBuffer);
        Map<Integer, Class<? extends BaseDescriptor>> map = blC.get(Integer.valueOf(i));
        if (map == null) {
            map = blC.get(-1);
        }
        Class<? extends BaseDescriptor> cls = map.get(Integer.valueOf(r));
        if (cls == null || cls.isInterface() || Modifier.isAbstract(cls.getModifiers())) {
            bjE.warning("No ObjectDescriptor found for objectTypeIndication " + Integer.toHexString(i) + " and tag " + Integer.toHexString(r) + " found: " + cls);
            afiVar = new UnknownDescriptor();
        } else {
            try {
                afiVar = cls.newInstance();
            } catch (Exception e) {
                bjE.log(Level.SEVERE, "Couldn't instantiate BaseDescriptor class " + cls + " for objectTypeIndication " + i + " and tag " + r, (Throwable) e);
                throw new RuntimeException(e);
            }
        }
        afiVar.e(r, byteBuffer);
        return afiVar;
    }
}
