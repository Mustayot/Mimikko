package com.google.gson;

import java.util.Map;
import java.util.Set;

/* compiled from: JsonObject.java */
/* loaded from: classes.dex */
public final class n extends k {
    private final com.google.gson.internal.g<String, k> aUX = new com.google.gson.internal.g<>();

    /* JADX INFO: Access modifiers changed from: package-private */
    @Override // com.google.gson.k
    /* renamed from: HO, reason: merged with bridge method [inline-methods] */
    public n HD() {
        n nVar = new n();
        for (Map.Entry<String, k> entry : this.aUX.entrySet()) {
            nVar.a(entry.getKey(), entry.getValue().HD());
        }
        return nVar;
    }

    public void a(String str, k kVar) {
        if (kVar == null) {
            kVar = m.aUW;
        }
        this.aUX.put(str, kVar);
    }

    public k cj(String str) {
        return this.aUX.remove(str);
    }

    public void D(String str, String str2) {
        a(str, X(str2));
    }

    public void a(String str, Number number) {
        a(str, X(number));
    }

    public void b(String str, Boolean bool) {
        a(str, X(bool));
    }

    public void a(String str, Character ch) {
        a(str, X(ch));
    }

    private k X(Object obj) {
        return obj == null ? m.aUW : new q(obj);
    }

    public Set<Map.Entry<String, k>> entrySet() {
        return this.aUX.entrySet();
    }

    public Set<String> keySet() {
        return this.aUX.keySet();
    }

    public int size() {
        return this.aUX.size();
    }

    public boolean has(String str) {
        return this.aUX.containsKey(str);
    }

    public k ck(String str) {
        return this.aUX.get(str);
    }

    public q cl(String str) {
        return (q) this.aUX.get(str);
    }

    public h cm(String str) {
        return (h) this.aUX.get(str);
    }

    public n cn(String str) {
        return (n) this.aUX.get(str);
    }

    public boolean equals(Object obj) {
        return obj == this || ((obj instanceof n) && ((n) obj).aUX.equals(this.aUX));
    }

    public int hashCode() {
        return this.aUX.hashCode();
    }
}
