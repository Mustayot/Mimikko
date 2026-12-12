/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.mv
 * 原始类名 : SizeConfigStrategy
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali   ->   decoded/smali/def/mv.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.graphics.Bitmap;
import android.os.Build;
import android.support.annotation.Nullable;
import android.support.annotation.RequiresApi;
import android.support.annotation.VisibleForTesting;
import java.util.Arrays;
import java.util.HashMap;
import java.util.Map;
import java.util.NavigableMap;
import java.util.TreeMap;

/* compiled from: SizeConfigStrategy.java */
@RequiresApi(19)
/* loaded from: classes.dex */
public class SizeConfigStrategy implements LruPoolStrategy {
    private static final Bitmap.Config[] aBA;
    private static final Bitmap.Config[] aBB;
    private static final int aBw = 8;
    private static final Bitmap.Config[] aBx;
    private static final Bitmap.Config[] aBy;
    private static final Bitmap.Config[] aBz;
    private final b aBC = new ArchTaskExecutor();
    private final mo<a, Bitmap> aAV = new GroupedLinkedMap<>();
    private final Map<Bitmap.Config, NavigableMap<Integer, Integer>> aBh = new HashMap();

    static {
        Bitmap.Config[] configArr = {Bitmap.Config.ARGB_8888, null};
        if (Build.VERSION.SDK_INT >= 26) {
            configArr = (Bitmap.Config[]) Arrays.copyOf(configArr, configArr.length + 1);
            configArr[configArr.length - 1] = Bitmap.Config.RGBA_F16;
        }
        aBx = configArr;
        aBy = aBx;
        aBz = new Bitmap.Config[]{Bitmap.Config.RGB_565};
        aBA = new Bitmap.Config[]{Bitmap.Config.ARGB_4444};
        aBB = new Bitmap.Config[]{Bitmap.Config.ALPHA_8};
    }

    @Override // def.ms
    public void n(Bitmap bitmap) {
        a d = this.aBC.d(rz.z(bitmap), bitmap.getConfig());
        this.aAV.a(d, bitmap);
        NavigableMap<Integer, Integer> c = c(bitmap.getConfig());
        Integer num = (Integer) c.get(Integer.valueOf(d.size));
        c.put(Integer.valueOf(d.size), Integer.valueOf(num != null ? 1 + num.intValue() : 1));
    }

    @Override // def.ms
    @Nullable
    public Bitmap b(int i, int i2, Bitmap.Config config) {
        a a2 = a(rz.i(i, i2, config), config);
        Bitmap b2 = this.aAV.b((mo<a, Bitmap>) a2);
        if (b2 != null) {
            a(Integer.valueOf(a2.size), b2);
            b2.reconfigure(i, i2, b2.getConfig() != null ? b2.getConfig() : Bitmap.Config.ARGB_8888);
        }
        return b2;
    }

    private a a(int i, Bitmap.Config config) {
        a d = this.aBC.d(i, config);
        for (Bitmap.Config config2 : d(config)) {
            Integer ceilingKey = c(config2).ceilingKey(Integer.valueOf(i));
            if (ceilingKey != null && ceilingKey.intValue() <= i * 8) {
                if (ceilingKey.intValue() == i) {
                    if (config2 == null) {
                        if (config == null) {
                            return d;
                        }
                    } else if (config2.equals(config)) {
                        return d;
                    }
                }
                this.aBC.a(d);
                return this.aBC.d(ceilingKey.intValue(), config2);
            }
        }
        return d;
    }

    @Override // def.ms
    @Nullable
    public Bitmap xZ() {
        Bitmap removeLast = this.aAV.removeLast();
        if (removeLast != null) {
            a(Integer.valueOf(rz.z(removeLast)), removeLast);
        }
        return removeLast;
    }

    private void a(Integer num, Bitmap bitmap) {
        NavigableMap<Integer, Integer> c = c(bitmap.getConfig());
        Integer num2 = (Integer) c.get(num);
        if (num2 == null) {
            throw new NullPointerException("Tried to decrement empty size, size: " + num + ", removed: " + o(bitmap) + ", this: " + this);
        }
        if (num2.intValue() == 1) {
            c.remove(num);
        } else {
            c.put(num, Integer.valueOf(num2.intValue() - 1));
        }
    }

    private NavigableMap<Integer, Integer> c(Bitmap.Config config) {
        NavigableMap<Integer, Integer> navigableMap = this.aBh.get(config);
        if (navigableMap != null) {
            return navigableMap;
        }
        TreeMap treeMap = new TreeMap();
        this.aBh.put(config, treeMap);
        return treeMap;
    }

    @Override // def.ms
    public String o(Bitmap bitmap) {
        return b(rz.z(bitmap), bitmap.getConfig());
    }

    @Override // def.ms
    public String c(int i, int i2, Bitmap.Config config) {
        return b(rz.i(i, i2, config), config);
    }

    @Override // def.ms
    public int p(Bitmap bitmap) {
        return rz.z(bitmap);
    }

    public String toString() {
        StringBuilder sb = new StringBuilder();
        sb.append("SizeConfigStrategy{groupedMap=");
        sb.append(this.aAV);
        sb.append(", sortedSizes=(");
        for (Map.Entry<Bitmap.Config, NavigableMap<Integer, Integer>> entry : this.aBh.entrySet()) {
            sb.append(entry.getKey());
            sb.append('[');
            sb.append(entry.getValue());
            sb.append("], ");
        }
        if (!this.aBh.isEmpty()) {
            sb.replace(sb.length() - 2, sb.length(), "");
        }
        sb.append(")}");
        return sb.toString();
    }

    /* compiled from: SizeConfigStrategy.java */
    @VisibleForTesting
    static class ArchTaskExecutor extends BaseKeyPool<a> {
        b() {
        }

        public a d(int i, Bitmap.Config config) {
            a yd = yd();
            yd.c(i, config);
            return yd;
        }

        /* JADX INFO: Access modifiers changed from: protected */
        @Override // def.mk
        /* renamed from: yl, reason: merged with bridge method [inline-methods] */
        public a yc() {
            return new R(this);
        }
    }

    /* compiled from: SizeConfigStrategy.java */
    @VisibleForTesting
    static final class R implements Poolable {
        private Bitmap.Config aAX;
        private final b aBE;
        int size;

        public a(b bVar) {
            this.aBE = bVar;
        }

        @VisibleForTesting
        a(b bVar, int i, Bitmap.Config config) {
            this(bVar);
            c(i, config);
        }

        public void c(int i, Bitmap.Config config) {
            this.size = i;
            this.aAX = config;
        }

        @Override // def.mt
        public void ya() {
            this.aBE.a(this);
        }

        public String toString() {
            return mv.b(this.size, this.aAX);
        }

        public boolean equals(Object obj) {
            if (!(obj instanceof R)) {
                return false;
            }
            a aVar = (a) obj;
            return this.size == aVar.size && rz.f(this.aAX, aVar.aAX);
        }

        public int hashCode() {
            return (this.size * 31) + (this.aAX != null ? this.aAX.hashCode() : 0);
        }
    }

    static String b(int i, Bitmap.Config config) {
        return "[" + i + "](" + config + ")";
    }

    private static Bitmap.Config[] d(Bitmap.Config config) {
        if (Build.VERSION.SDK_INT >= 26 && Bitmap.Config.RGBA_F16.equals(config)) {
            return aBy;
        }
        switch (AnonymousClass1.aBD[config.ordinal()]) {
            case 1:
                return aBx;
            case 2:
                return aBz;
            case 3:
                return aBA;
            case 4:
                return aBB;
            default:
                return new Bitmap.Config[]{config};
        }
    }

    /* compiled from: SizeConfigStrategy.java */
    /* renamed from: def.mv$1, reason: invalid class name */
    static /* synthetic */ class AnonymousClass1 {
        static final /* synthetic */ int[] aBD = new int[Bitmap.Config.values().length];

        static {
            try {
                aBD[Bitmap.Config.ARGB_8888.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                aBD[Bitmap.Config.RGB_565.ordinal()] = 2;
            } catch (NoSuchFieldError unused2) {
            }
            try {
                aBD[Bitmap.Config.ARGB_4444.ordinal()] = 3;
            } catch (NoSuchFieldError unused3) {
            }
            try {
                aBD[Bitmap.Config.ALPHA_8.ordinal()] = 4;
            } catch (NoSuchFieldError unused4) {
            }
        }
    }
}
