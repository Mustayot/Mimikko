package com.mimikko.common.bean;

import def.zt;

/* compiled from: HttpResult.java */
/* loaded from: classes.dex */
public class d<T> {

    @zt("body")
    private T body;

    @zt("code")
    private int code;

    @zt("msg")
    private String msg;

    public int getCode() {
        return this.code;
    }

    public void setCode(int i) {
        this.code = i;
    }

    public String getMsg() {
        return this.msg;
    }

    public void setMsg(String str) {
        this.msg = str;
    }

    public T XB() {
        return this.body;
    }

    public void al(T t) {
        this.body = t;
    }
}
