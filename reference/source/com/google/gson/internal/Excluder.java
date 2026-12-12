package com.google.gson.internal;

import com.google.gson.v;
import com.google.gson.w;
import def.zr;
import def.zu;
import def.zv;
import def.zx;
import java.io.IOException;
import java.lang.reflect.Field;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Iterator;
import java.util.List;

/* loaded from: classes.dex */
public final class Excluder implements w, Cloneable {
    private static final double aVj = -1.0d;
    public static final Excluder aVk = new Excluder();
    private boolean aVo;
    private double aVl = aVj;
    private int aVm = 136;
    private boolean aVn = true;
    private List<com.google.gson.b> aVp = Collections.emptyList();
    private List<com.google.gson.b> aVq = Collections.emptyList();

    /* JADX INFO: Access modifiers changed from: protected */
    /* renamed from: Ib, reason: merged with bridge method [inline-methods] */
    public Excluder clone() {
        try {
            return (Excluder) super.clone();
        } catch (CloneNotSupportedException e) {
            throw new AssertionError(e);
        }
    }

    public Excluder r(double d) {
        Excluder clone = clone();
        clone.aVl = d;
        return clone;
    }

    public Excluder l(int... iArr) {
        Excluder clone = clone();
        clone.aVm = 0;
        for (int i : iArr) {
            clone.aVm = i | clone.aVm;
        }
        return clone;
    }

    public Excluder Ic() {
        Excluder clone = clone();
        clone.aVn = false;
        return clone;
    }

    public Excluder Id() {
        Excluder clone = clone();
        clone.aVo = true;
        return clone;
    }

    public Excluder a(com.google.gson.b bVar, boolean z, boolean z2) {
        Excluder clone = clone();
        if (z) {
            clone.aVp = new ArrayList(this.aVp);
            clone.aVp.add(bVar);
        }
        if (z2) {
            clone.aVq = new ArrayList(this.aVq);
            clone.aVq.add(bVar);
        }
        return clone;
    }

    @Override // com.google.gson.w
    public <T> v<T> a(final com.google.gson.e eVar, final zx<T> zxVar) {
        Class<? super T> IA = zxVar.IA();
        final boolean b = b(IA, true);
        final boolean b2 = b(IA, false);
        if (b || b2) {
            return new v<T>() { // from class: com.google.gson.internal.Excluder.1
                private v<T> aUK;

                @Override // com.google.gson.v
                public T b(com.google.gson.stream.a aVar) throws IOException {
                    if (b2) {
                        aVar.skipValue();
                        return null;
                    }
                    return Ie().b(aVar);
                }

                @Override // com.google.gson.v
                public void a(com.google.gson.stream.c cVar, T t) throws IOException {
                    if (b) {
                        cVar.Iz();
                    } else {
                        Ie().a(cVar, (com.google.gson.stream.c) t);
                    }
                }

                private v<T> Ie() {
                    v<T> vVar = this.aUK;
                    if (vVar != null) {
                        return vVar;
                    }
                    v<T> a = eVar.a(Excluder.this, zxVar);
                    this.aUK = a;
                    return a;
                }
            };
        }
        return null;
    }

    public boolean a(Field field, boolean z) {
        zr zrVar;
        if ((this.aVm & field.getModifiers()) != 0) {
            return true;
        }
        if ((this.aVl != aVj && !a((zu) field.getAnnotation(zu.class), (zv) field.getAnnotation(zv.class))) || field.isSynthetic()) {
            return true;
        }
        if (this.aVo && ((zrVar = (zr) field.getAnnotation(zr.class)) == null || (!z ? zrVar.HW() : zrVar.HV()))) {
            return true;
        }
        if ((!this.aVn && L(field.getType())) || K(field.getType())) {
            return true;
        }
        List<com.google.gson.b> list = z ? this.aVp : this.aVq;
        if (list.isEmpty()) {
            return false;
        }
        com.google.gson.c cVar = new com.google.gson.c(field);
        Iterator<com.google.gson.b> it = list.iterator();
        while (it.hasNext()) {
            if (it.next().a(cVar)) {
                return true;
            }
        }
        return false;
    }

    public boolean b(Class<?> cls, boolean z) {
        if (this.aVl != aVj && !a((zu) cls.getAnnotation(zu.class), (zv) cls.getAnnotation(zv.class))) {
            return true;
        }
        if ((!this.aVn && L(cls)) || K(cls)) {
            return true;
        }
        Iterator<com.google.gson.b> it = (z ? this.aVp : this.aVq).iterator();
        while (it.hasNext()) {
            if (it.next().H(cls)) {
                return true;
            }
        }
        return false;
    }

    private boolean K(Class<?> cls) {
        return !Enum.class.isAssignableFrom(cls) && (cls.isAnonymousClass() || cls.isLocalClass());
    }

    private boolean L(Class<?> cls) {
        return cls.isMemberClass() && !M(cls);
    }

    private boolean M(Class<?> cls) {
        return (cls.getModifiers() & 8) != 0;
    }

    private boolean a(zu zuVar, zv zvVar) {
        return a(zuVar) && a(zvVar);
    }

    private boolean a(zu zuVar) {
        return zuVar == null || zuVar.HZ() <= this.aVl;
    }

    private boolean a(zv zvVar) {
        return zvVar == null || zvVar.HZ() > this.aVl;
    }
}
