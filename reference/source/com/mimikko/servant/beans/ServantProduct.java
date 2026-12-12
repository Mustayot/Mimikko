package com.mimikko.servant.beans;

import def.zt;

/* loaded from: classes2.dex */
public class ServantProduct {

    @zt("DataJson")
    private String dataJson;

    @zt("ServantProductId")
    private String id;

    @zt("ServantProductName")
    private String name;

    @zt("Resource")
    private String resource;

    @zt("ServantIdList")
    private String servantId;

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

    public String getServantId() {
        return this.servantId;
    }

    public void setServantId(String str) {
        this.servantId = str;
    }

    public String getResource() {
        return this.resource;
    }

    public void setResource(String str) {
        this.resource = str;
    }

    public String getDataJson() {
        return this.dataJson;
    }

    public void setDataJson(String str) {
        this.dataJson = str;
    }

    public String toString() {
        return "ServantProduct{id='" + this.id + "', name='" + this.name + "', servantId='" + this.servantId + "', resource='" + this.resource + "', dataJson='" + this.dataJson + "'}";
    }
}
