package com.google.gson;

import java.math.BigDecimal;
import java.math.BigInteger;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;

/* compiled from: JsonArray.java */
/* loaded from: classes.dex */
public final class h extends k implements Iterable<k> {
    private final List<k> aUV;

    public h() {
        this.aUV = new ArrayList();
    }

    public h(int i) {
        this.aUV = new ArrayList(i);
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    @Override // com.google.gson.k
    /* renamed from: Hu, reason: merged with bridge method [inline-methods] */
    public h HD() {
        if (!this.aUV.isEmpty()) {
            h hVar = new h(this.aUV.size());
            Iterator<k> it = this.aUV.iterator();
            while (it.hasNext()) {
                hVar.b(it.next().HD());
            }
            return hVar;
        }
        return new h();
    }

    public void a(Boolean bool) {
        this.aUV.add(bool == null ? m.aUW : new q(bool));
    }

    public void a(Character ch) {
        this.aUV.add(ch == null ? m.aUW : new q(ch));
    }

    public void a(Number number) {
        this.aUV.add(number == null ? m.aUW : new q(number));
    }

    public void ci(String str) {
        this.aUV.add(str == null ? m.aUW : new q(str));
    }

    public void b(k kVar) {
        if (kVar == null) {
            kVar = m.aUW;
        }
        this.aUV.add(kVar);
    }

    public void a(h hVar) {
        this.aUV.addAll(hVar.aUV);
    }

    public k a(int i, k kVar) {
        return this.aUV.set(i, kVar);
    }

    public boolean c(k kVar) {
        return this.aUV.remove(kVar);
    }

    public k eG(int i) {
        return this.aUV.remove(i);
    }

    public boolean d(k kVar) {
        return this.aUV.contains(kVar);
    }

    public int size() {
        return this.aUV.size();
    }

    @Override // java.lang.Iterable
    public Iterator<k> iterator() {
        return this.aUV.iterator();
    }

    public k eH(int i) {
        return this.aUV.get(i);
    }

    @Override // com.google.gson.k
    public Number Hv() {
        if (this.aUV.size() == 1) {
            return this.aUV.get(0).Hv();
        }
        throw new IllegalStateException();
    }

    @Override // com.google.gson.k
    public String Hw() {
        if (this.aUV.size() == 1) {
            return this.aUV.get(0).Hw();
        }
        throw new IllegalStateException();
    }

    @Override // com.google.gson.k
    public double getAsDouble() {
        if (this.aUV.size() == 1) {
            return this.aUV.get(0).getAsDouble();
        }
        throw new IllegalStateException();
    }

    @Override // com.google.gson.k
    public BigDecimal Hx() {
        if (this.aUV.size() == 1) {
            return this.aUV.get(0).Hx();
        }
        throw new IllegalStateException();
    }

    @Override // com.google.gson.k
    public BigInteger Hy() {
        if (this.aUV.size() == 1) {
            return this.aUV.get(0).Hy();
        }
        throw new IllegalStateException();
    }

    @Override // com.google.gson.k
    public float Hz() {
        if (this.aUV.size() == 1) {
            return this.aUV.get(0).Hz();
        }
        throw new IllegalStateException();
    }

    @Override // com.google.gson.k
    public long getAsLong() {
        if (this.aUV.size() == 1) {
            return this.aUV.get(0).getAsLong();
        }
        throw new IllegalStateException();
    }

    @Override // com.google.gson.k
    public int getAsInt() {
        if (this.aUV.size() == 1) {
            return this.aUV.get(0).getAsInt();
        }
        throw new IllegalStateException();
    }

    @Override // com.google.gson.k
    public byte HA() {
        if (this.aUV.size() == 1) {
            return this.aUV.get(0).HA();
        }
        throw new IllegalStateException();
    }

    @Override // com.google.gson.k
    public char HB() {
        if (this.aUV.size() == 1) {
            return this.aUV.get(0).HB();
        }
        throw new IllegalStateException();
    }

    @Override // com.google.gson.k
    public short HC() {
        if (this.aUV.size() == 1) {
            return this.aUV.get(0).HC();
        }
        throw new IllegalStateException();
    }

    @Override // com.google.gson.k
    public boolean getAsBoolean() {
        if (this.aUV.size() == 1) {
            return this.aUV.get(0).getAsBoolean();
        }
        throw new IllegalStateException();
    }

    public boolean equals(Object obj) {
        return obj == this || ((obj instanceof h) && ((h) obj).aUV.equals(this.aUV));
    }

    public int hashCode() {
        return this.aUV.hashCode();
    }
}
