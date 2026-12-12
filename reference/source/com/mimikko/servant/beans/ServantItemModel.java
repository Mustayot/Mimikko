package com.mimikko.servant.beans;

import def.zt;

/* loaded from: classes2.dex */
public class ServantItemModel {

    @zt("Favorability")
    private int favorability;

    @zt("ServantImageUrl")
    private String imageUrl;

    @zt("IsDefault")
    private Boolean isDefault;

    @zt("Level")
    private int level;

    @zt("MaxFavorability")
    private int maxFavorability;

    @zt("ServantName")
    private String name;

    @zt("ServantResource")
    private String resource;

    @zt("ServantId")
    private String servantId;
    private int status;

    public int getFavorability() {
        return this.favorability;
    }

    public void setFavorability(int i) {
        this.favorability = i;
    }

    public Boolean getDefault() {
        return this.isDefault;
    }

    public void setDefault(Boolean bool) {
        this.isDefault = bool;
    }

    public int getLevel() {
        return this.level;
    }

    public void setLevel(int i) {
        this.level = i;
    }

    public int getMaxFavorability() {
        return this.maxFavorability;
    }

    public void setMaxFavorability(int i) {
        this.maxFavorability = i;
    }

    public String getServantId() {
        return this.servantId;
    }

    public void setServantId(String str) {
        this.servantId = str;
    }

    public String getImageUrl() {
        return this.imageUrl;
    }

    public void setImageUrl(String str) {
        this.imageUrl = str;
    }

    public String getName() {
        return this.name;
    }

    public void setName(String str) {
        this.name = str;
    }

    public String getResource() {
        return this.resource;
    }

    public void setResource(String str) {
        this.resource = str;
    }

    public int getStatus() {
        return this.status;
    }

    public void setStatus(int i) {
        this.status = i;
    }

    public String toString() {
        return "ServantItemModel{favorability=" + this.favorability + ", isDefault=" + this.isDefault + ", level=" + this.level + ", maxFavorability=" + this.maxFavorability + ", servantId='" + this.servantId + "', imageUrl='" + this.imageUrl + "', name='" + this.name + "', resource='" + this.resource + "', status=" + this.status + '}';
    }
}
