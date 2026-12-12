package com.mimikko.servant.beans;

import def.zt;

/* loaded from: classes2.dex */
public class PackageInfo {

    @zt("ServantPackId")
    private String id;

    @zt("Language")
    private String language;

    @zt("Level")
    private int level;

    @zt("FileNameAndMD5")
    private PackageVerify verify;

    public String getId() {
        return this.id;
    }

    public void setId(String str) {
        this.id = str;
    }

    public String getLanguage() {
        return this.language;
    }

    public void setLanguage(String str) {
        this.language = str;
    }

    public int getLevel() {
        return this.level;
    }

    public void setLevel(int i) {
        this.level = i;
    }

    public PackageVerify getVerify() {
        return this.verify;
    }

    public void setVerify(PackageVerify packageVerify) {
        this.verify = packageVerify;
    }

    public String toString() {
        return "PackageInfo{id='" + this.id + "', language='" + this.language + "', level=" + this.level + ", verify=" + this.verify + '}';
    }
}
