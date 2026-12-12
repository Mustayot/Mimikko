package com.mimikko.common.bean;

import def.zt;

/* compiled from: KeyValuePair.java */
/* loaded from: classes.dex */
public class e {

    @zt("Key")
    private String key;

    @zt("Value")
    private String value;

    public e() {
    }

    public e(String str, String str2) {
        this.key = str;
        this.value = str2;
    }

    public String getKey() {
        return this.key;
    }

    public void setKey(String str) {
        this.key = str;
    }

    public String getValue() {
        return this.value;
    }

    public void setValue(String str) {
        this.value = str;
    }

    public String toString() {
        return "KeyValuePair{key='" + this.key + "', value='" + this.value + "'}";
    }
}
