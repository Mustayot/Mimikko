package com.mimikko.servant.function.debug;

import def.zt;
import java.io.Serializable;

/* compiled from: ServantSkinInfo.java */
/* loaded from: classes2.dex */
public class c implements Serializable {

    @zt("name")
    String name;

    public String toString() {
        return "ServantSkinInfo{name='" + this.name + "'}";
    }

    public String getName() {
        return this.name;
    }

    public void setName(String str) {
        this.name = str;
    }
}
