package com.mimikko.servant.models;

import com.mimikko.servant.beans.ViewMatrix;
import def.aub;
import def.zt;

/* loaded from: classes2.dex */
public class DumpServant {

    @zt(aub.bOS)
    public String cover;

    @zt("id")
    public String id;

    @zt("language")
    public String language;

    @zt("maxLevel")
    public int maxLevel;

    @zt("name")
    public String name;

    @zt("viewMatrix")
    public ViewMatrix viewMatrix;

    @zt("viewMatrix1")
    public ViewMatrix viewMatrix1;

    public DumpServant() {
    }

    public DumpServant(Servant servant) {
        this.id = servant.getId();
        this.cover = servant.getCover();
        this.maxLevel = servant.getMaxLevel();
        this.language = servant.getLanguage();
        this.viewMatrix = servant.getViewMatrix();
        this.viewMatrix1 = servant.getViewMatrix1();
    }
}
