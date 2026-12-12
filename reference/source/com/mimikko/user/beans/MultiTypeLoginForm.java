package com.mimikko.user.beans;

import com.mimikko.common.network.d;

/* loaded from: classes2.dex */
public class MultiTypeLoginForm implements d {
    private String id;
    private String password;

    public MultiTypeLoginForm(String str, String str2) {
        this.id = str;
        this.password = str2;
    }

    public String getId() {
        return this.id;
    }

    public void setId(String str) {
        this.id = str;
    }

    public String getPassword() {
        return this.password;
    }

    public void setPassword(String str) {
        this.password = str;
    }

    @Override // com.mimikko.common.network.d
    public String toJson() {
        return String.format("{\"id\": \"%s\", \"password\":\"%s\"}", this.id, this.password);
    }
}
