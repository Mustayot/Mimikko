/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.aab
 * 原始类名 : Extension
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/aab.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import def.ExtendableMessageNano;
import java.io.IOException;
import java.lang.reflect.Array;
import java.util.ArrayList;
import java.util.List;

/* compiled from: Extension.java */
/* loaded from: classes3.dex */
public class Extension<M extends ExtendableMessageNano<M>, T> {
    public static final int TYPE_FLOAT = 2;
    public static final int TYPE_STRING = 9;
    public static final int aZA = 12;
    public static final int aZB = 13;
    public static final int aZC = 14;
    public static final int aZD = 15;
    public static final int aZE = 16;
    public static final int aZF = 17;
    public static final int aZG = 18;
    public static final int aZs = 3;
    public static final int aZt = 4;
    public static final int aZu = 5;
    public static final int aZv = 6;
    public static final int aZw = 7;
    public static final int aZx = 8;
    public static final int aZy = 10;
    public static final int aZz = 11;
    public static final int cy = 1;
    protected final boolean aZH;
    protected final Class<T> clazz;
    public final int tag;
    protected final int type;

    @Deprecated
    public static <M extends ExtendableMessageNano<M>, T extends MessageNano> aab<M, T> a(int i, Class<T> cls, int i2) {
        return new Extension<>(i, cls, i2, false);
    }

    public static <M extends ExtendableMessageNano<M>, T extends MessageNano> aab<M, T> a(int i, Class<T> cls, long j) {
        return new Extension<>(i, cls, (int) j, false);
    }

    public static <M extends ExtendableMessageNano<M>, T extends MessageNano> aab<M, T[]> b(int i, Class<T[]> cls, long j) {
        return new Extension<>(i, cls, (int) j, true);
    }

    public static <M extends ExtendableMessageNano<M>, T> aab<M, T> c(int i, Class<T> cls, long j) {
        return new R(i, cls, (int) j, false, 0, 0);
    }

    public static <M extends ExtendableMessageNano<M>, T> aab<M, T> a(int i, Class<T> cls, long j, long j2, long j3) {
        return new R(i, cls, (int) j, true, (int) j2, (int) j3);
    }

    private aab(int i, Class<T> cls, int i2, boolean z) {
        this.type = i;
        this.clazz = cls;
        this.tag = i2;
        this.aZH = z;
    }

    final T L(List<aaj> list) {
        if (list == null) {
            return null;
        }
        return this.aZH ? M(list) : N(list);
    }

    private T M(List<aaj> list) {
        ArrayList arrayList = new ArrayList();
        for (int i = 0; i < list.size(); i++) {
            aaj aajVar = list.get(i);
            if (aajVar.aFR.length != 0) {
                a(aajVar, arrayList);
            }
        }
        int size = arrayList.size();
        if (size == 0) {
            return null;
        }
        T cast = this.clazz.cast(Array.newInstance(this.clazz.getComponentType(), size));
        for (int i2 = 0; i2 < size; i2++) {
            Array.set(cast, i2, arrayList.get(i2));
        }
        return cast;
    }

    private T N(List<aaj> list) {
        if (list.isEmpty()) {
            return null;
        }
        return this.clazz.cast(p(zy.E(list.get(list.size() - 1).aFR)));
    }

    protected Object p(zy zyVar) {
        Class componentType = this.aZH ? this.clazz.getComponentType() : this.clazz;
        try {
            switch (this.type) {
                case 10:
                    aah aahVar = (aah) componentType.newInstance();
                    zyVar.a(aahVar, aak.fv(this.tag));
                    return aahVar;
                case 11:
                    aah aahVar2 = (aah) componentType.newInstance();
                    zyVar.a(aahVar2);
                    return aahVar2;
                default:
                    throw new IllegalArgumentException("Unknown type " + this.type);
            }
        } catch (IOException e) {
            throw new IllegalArgumentException("Error reading extension field", e);
        } catch (IllegalAccessException e2) {
            throw new IllegalArgumentException("Error creating instance of class " + componentType, e2);
        } catch (InstantiationException e3) {
            throw new IllegalArgumentException("Error creating instance of class " + componentType, e3);
        }
    }

    protected void a(aaj aajVar, List<Object> list) {
        list.add(p(zy.E(aajVar.aFR)));
    }

    void a(Object obj, zz zzVar) throws IOException {
        if (this.aZH) {
            c(obj, zzVar);
        } else {
            b(obj, zzVar);
        }
    }

    protected void b(Object obj, zz zzVar) {
        try {
            zzVar.fl(this.tag);
            switch (this.type) {
                case 10:
                    int fv = aak.fv(this.tag);
                    zzVar.b((aah) obj);
                    zzVar.aP(fv, 4);
                    return;
                case 11:
                    zzVar.c((aah) obj);
                    return;
                default:
                    throw new IllegalArgumentException("Unknown type " + this.type);
            }
        } catch (IOException e) {
            throw new IllegalStateException(e);
        }
    }

    protected void c(Object obj, zz zzVar) {
        int length = Array.getLength(obj);
        for (int i = 0; i < length; i++) {
            Object obj2 = Array.get(obj, i);
            if (obj2 != null) {
                b(obj2, zzVar);
            }
        }
    }

    int ab(Object obj) {
        if (this.aZH) {
            return ac(obj);
        }
        return ad(obj);
    }

    protected int ac(Object obj) {
        int length = Array.getLength(obj);
        int i = 0;
        for (int i2 = 0; i2 < length; i2++) {
            if (Array.get(obj, i2) != null) {
                i += ad(Array.get(obj, i2));
            }
        }
        return i;
    }

    protected int ad(Object obj) {
        int fv = aak.fv(this.tag);
        switch (this.type) {
            case 10:
                return zz.c(fv, (aah) obj);
            case 11:
                return zz.d(fv, (aah) obj);
            default:
                throw new IllegalArgumentException("Unknown type " + this.type);
        }
    }

    /* compiled from: Extension.java */
    private static class R<M extends ExtendableMessageNano<M>, T> extends Extension<M, T> {
        private final int aZI;
        private final int aZJ;

        public a(int i, Class<T> cls, int i2, boolean z, int i3, int i4) {
            super(i, cls, i2, z);
            this.aZI = i3;
            this.aZJ = i4;
        }

        @Override // def.aab
        protected Object p(zy zyVar) {
            try {
                return zyVar.eW(this.type);
            } catch (IOException e) {
                throw new IllegalArgumentException("Error reading extension field", e);
            }
        }

        @Override // def.aab
        protected void a(aaj aajVar, List<Object> list) {
            if (aajVar.tag == this.aZI) {
                list.add(p(zy.E(aajVar.aFR)));
                return;
            }
            zy E = zy.E(aajVar.aFR);
            try {
                E.eR(E.Jf());
                while (!E.Jm()) {
                    list.add(p(E));
                }
            } catch (IOException e) {
                throw new IllegalArgumentException("Error reading extension field", e);
            }
        }

        @Override // def.aab
        protected final void b(Object obj, zz zzVar) {
            try {
                zzVar.fl(this.tag);
                switch (this.type) {
                    case 1:
                        zzVar.t(((Double) obj).doubleValue());
                        return;
                    case 2:
                        zzVar.an(((Float) obj).floatValue());
                        return;
                    case 3:
                        zzVar.aU(((Long) obj).longValue());
                        return;
                    case 4:
                        zzVar.aT(((Long) obj).longValue());
                        return;
                    case 5:
                        zzVar.eX(((Integer) obj).intValue());
                        return;
                    case 6:
                        zzVar.aV(((Long) obj).longValue());
                        return;
                    case 7:
                        zzVar.eY(((Integer) obj).intValue());
                        return;
                    case 8:
                        zzVar.bP(((Boolean) obj).booleanValue());
                        return;
                    case 9:
                        zzVar.cw((String) obj);
                        return;
                    case 10:
                    case 11:
                    default:
                        throw new IllegalArgumentException("Unknown type " + this.type);
                    case 12:
                        zzVar.G((byte[]) obj);
                        return;
                    case 13:
                        zzVar.eZ(((Integer) obj).intValue());
                        return;
                    case 14:
                        zzVar.fa(((Integer) obj).intValue());
                        return;
                    case 15:
                        zzVar.fb(((Integer) obj).intValue());
                        return;
                    case 16:
                        zzVar.aW(((Long) obj).longValue());
                        return;
                    case 17:
                        zzVar.fc(((Integer) obj).intValue());
                        return;
                    case 18:
                        zzVar.aX(((Long) obj).longValue());
                        return;
                }
            } catch (IOException e) {
                throw new IllegalStateException(e);
            }
        }

        /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
        @Override // def.aab
        protected void c(Object obj, zz zzVar) {
            if (this.tag == this.aZI) {
                super.c(obj, zzVar);
                return;
            }
            if (this.tag == this.aZJ) {
                int length = Array.getLength(obj);
                int ae = ae(obj);
                try {
                    zzVar.fl(this.tag);
                    zzVar.fl(ae);
                    int i = this.type;
                    int i2 = 0;
                    switch (i) {
                        case 1:
                            while (i2 < length) {
                                zzVar.t(Array.getDouble(obj, i2));
                                i2++;
                            }
                            return;
                        case 2:
                            while (i2 < length) {
                                zzVar.an(Array.getFloat(obj, i2));
                                i2++;
                            }
                            return;
                        case 3:
                            while (i2 < length) {
                                zzVar.aU(Array.getLong(obj, i2));
                                i2++;
                            }
                            return;
                        case 4:
                            while (i2 < length) {
                                zzVar.aT(Array.getLong(obj, i2));
                                i2++;
                            }
                            return;
                        case 5:
                            while (i2 < length) {
                                zzVar.eX(Array.getInt(obj, i2));
                                i2++;
                            }
                            return;
                        case 6:
                            while (i2 < length) {
                                zzVar.aV(Array.getLong(obj, i2));
                                i2++;
                            }
                            return;
                        case 7:
                            while (i2 < length) {
                                zzVar.eY(Array.getInt(obj, i2));
                                i2++;
                            }
                            return;
                        case 8:
                            while (i2 < length) {
                                zzVar.bP(Array.getBoolean(obj, i2));
                                i2++;
                            }
                            return;
                        default:
                            switch (i) {
                                case 13:
                                    while (i2 < length) {
                                        zzVar.eZ(Array.getInt(obj, i2));
                                        i2++;
                                    }
                                    return;
                                case 14:
                                    while (i2 < length) {
                                        zzVar.fa(Array.getInt(obj, i2));
                                        i2++;
                                    }
                                    return;
                                case 15:
                                    while (i2 < length) {
                                        zzVar.fb(Array.getInt(obj, i2));
                                        i2++;
                                    }
                                    return;
                                case 16:
                                    while (i2 < length) {
                                        zzVar.aW(Array.getLong(obj, i2));
                                        i2++;
                                    }
                                    return;
                                case 17:
                                    while (i2 < length) {
                                        zzVar.fc(Array.getInt(obj, i2));
                                        i2++;
                                    }
                                    return;
                                case 18:
                                    while (i2 < length) {
                                        zzVar.aX(Array.getLong(obj, i2));
                                        i2++;
                                    }
                                    return;
                                default:
                                    throw new IllegalArgumentException("Unpackable type " + this.type);
                            }
                    }
                } catch (IOException e) {
                    throw new IllegalStateException(e);
                }
            }
            throw new IllegalArgumentException("Unexpected repeated extension tag " + this.tag + ", unequal to both non-packed variant " + this.aZI + " and packed variant " + this.aZJ);
        }

        /*  JADX ERROR: JadxRuntimeException in pass: RegionMakerVisitor
            jadx.core.utils.exceptions.JadxRuntimeException: Failed to find switch 'out' block (already processed)
            	at jadx.core.dex.visitors.regions.maker.SwitchRegionMaker.calcSwitchOut(SwitchRegionMaker.java:202)
            	at jadx.core.dex.visitors.regions.maker.SwitchRegionMaker.process(SwitchRegionMaker.java:61)
            	at jadx.core.dex.visitors.regions.maker.RegionMaker.traverse(RegionMaker.java:115)
            	at jadx.core.dex.visitors.regions.maker.RegionMaker.makeRegion(RegionMaker.java:69)
            	at jadx.core.dex.visitors.regions.maker.SwitchRegionMaker.processFallThroughCases(SwitchRegionMaker.java:105)
            	at jadx.core.dex.visitors.regions.maker.SwitchRegionMaker.process(SwitchRegionMaker.java:64)
            	at jadx.core.dex.visitors.regions.maker.RegionMaker.traverse(RegionMaker.java:115)
            	at jadx.core.dex.visitors.regions.maker.RegionMaker.makeRegion(RegionMaker.java:69)
            	at jadx.core.dex.visitors.regions.maker.RegionMaker.makeMthRegion(RegionMaker.java:49)
            	at jadx.core.dex.visitors.regions.RegionMakerVisitor.visit(RegionMakerVisitor.java:25)
            */
        /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
        private int ae(java.lang.Object r6) {
            /*
                r5 = this;
                int r0 = java.lang.reflect.Array.getLength(r6)
                int r1 = r5.type
                r2 = 0
                switch(r1) {
                    case 1: goto L92;
                    case 2: goto L8f;
                    case 3: goto L80;
                    case 4: goto L71;
                    case 5: goto L62;
                    case 6: goto L92;
                    case 7: goto L8f;
                    case 8: goto L94;
                    default: goto La;
                }
            La:
                switch(r1) {
                    case 13: goto L53;
                    case 14: goto L44;
                    case 15: goto L8f;
                    case 16: goto L92;
                    case 17: goto L35;
                    case 18: goto L26;
                    default: goto Ld;
                }
            Ld:
                java.lang.IllegalArgumentException r6 = new java.lang.IllegalArgumentException
                java.lang.StringBuilder r0 = new java.lang.StringBuilder
                r0.<init>()
                java.lang.String r1 = "Unexpected non-packable type "
                r0.append(r1)
                int r1 = r5.type
                r0.append(r1)
                java.lang.String r0 = r0.toString()
                r6.<init>(r0)
                throw r6
            L26:
                r1 = 0
            L27:
                if (r2 >= r0) goto L95
                long r3 = java.lang.reflect.Array.getLong(r6, r2)
                int r3 = def.zz.bc(r3)
                int r1 = r1 + r3
                int r2 = r2 + 1
                goto L27
            L35:
                r1 = 0
            L36:
                if (r2 >= r0) goto L95
                int r3 = java.lang.reflect.Array.getInt(r6, r2)
                int r3 = def.zz.fi(r3)
                int r1 = r1 + r3
                int r2 = r2 + 1
                goto L36
            L44:
                r1 = 0
            L45:
                if (r2 >= r0) goto L95
                int r3 = java.lang.reflect.Array.getInt(r6, r2)
                int r3 = def.zz.fg(r3)
                int r1 = r1 + r3
                int r2 = r2 + 1
                goto L45
            L53:
                r1 = 0
            L54:
                if (r2 >= r0) goto L95
                int r3 = java.lang.reflect.Array.getInt(r6, r2)
                int r3 = def.zz.ff(r3)
                int r1 = r1 + r3
                int r2 = r2 + 1
                goto L54
            L62:
                r1 = 0
            L63:
                if (r2 >= r0) goto L95
                int r3 = java.lang.reflect.Array.getInt(r6, r2)
                int r3 = def.zz.fd(r3)
                int r1 = r1 + r3
                int r2 = r2 + 1
                goto L63
            L71:
                r1 = 0
            L72:
                if (r2 >= r0) goto L95
                long r3 = java.lang.reflect.Array.getLong(r6, r2)
                int r3 = def.zz.aY(r3)
                int r1 = r1 + r3
                int r2 = r2 + 1
                goto L72
            L80:
                r1 = 0
            L81:
                if (r2 >= r0) goto L95
                long r3 = java.lang.reflect.Array.getLong(r6, r2)
                int r3 = def.zz.aZ(r3)
                int r1 = r1 + r3
                int r2 = r2 + 1
                goto L81
            L8f:
                int r0 = r0 * 4
                goto L94
            L92:
                int r0 = r0 * 8
            L94:
                r1 = r0
            L95:
                return r1
            */
            throw new UnsupportedOperationException("Method not decompiled: def.aab.a.ae(java.lang.Object):int");
        }

        @Override // def.aab
        protected int ac(Object obj) {
            if (this.tag == this.aZI) {
                return super.ac(obj);
            }
            if (this.tag == this.aZJ) {
                int ae = ae(obj);
                return ae + zz.fm(ae) + zz.fm(this.tag);
            }
            throw new IllegalArgumentException("Unexpected repeated extension tag " + this.tag + ", unequal to both non-packed variant " + this.aZI + " and packed variant " + this.aZJ);
        }

        @Override // def.aab
        protected final int ad(Object obj) {
            int fv = aak.fv(this.tag);
            switch (this.type) {
                case 1:
                    return zz.b(fv, ((Double) obj).doubleValue());
                case 2:
                    return zz.c(fv, ((Float) obj).floatValue());
                case 3:
                    return zz.h(fv, ((Long) obj).longValue());
                case 4:
                    return zz.g(fv, ((Long) obj).longValue());
                case 5:
                    return zz.aJ(fv, ((Integer) obj).intValue());
                case 6:
                    return zz.i(fv, ((Long) obj).longValue());
                case 7:
                    return zz.aK(fv, ((Integer) obj).intValue());
                case 8:
                    return zz.h(fv, ((Boolean) obj).booleanValue());
                case 9:
                    return zz.h(fv, (String) obj);
                case 10:
                case 11:
                default:
                    throw new IllegalArgumentException("Unknown type " + this.type);
                case 12:
                    return zz.c(fv, (byte[]) obj);
                case 13:
                    return zz.aL(fv, ((Integer) obj).intValue());
                case 14:
                    return zz.aM(fv, ((Integer) obj).intValue());
                case 15:
                    return zz.aN(fv, ((Integer) obj).intValue());
                case 16:
                    return zz.j(fv, ((Long) obj).longValue());
                case 17:
                    return zz.aO(fv, ((Integer) obj).intValue());
                case 18:
                    return zz.k(fv, ((Long) obj).longValue());
            }
        }
    }
}
