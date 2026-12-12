package com.mimikko.schedule.utils.audiopicker;

import java.util.ArrayList;
import java.util.List;

/* compiled from: Directory.java */
/* loaded from: classes2.dex */
class e<T> {
    private List<T> dec = new ArrayList();
    private String id;
    private String name;
    private String path;

    e() {
    }

    public String getId() {
        return this.id;
    }

    public void setId(String str) {
        this.id = str;
    }

    public String getName() {
        return this.name;
    }

    public void setName(String str) {
        this.name = str;
    }

    public List<T> getFiles() {
        return this.dec;
    }

    public void bm(List<T> list) {
        this.dec = list;
    }

    public void aX(T t) {
        this.dec.add(t);
    }

    public String getPath() {
        return this.path;
    }

    public void setPath(String str) {
        this.path = str;
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (obj instanceof e) {
            return this.path.equals(((e) obj).path);
        }
        return false;
    }

    public int hashCode() {
        return this.path.hashCode();
    }
}
