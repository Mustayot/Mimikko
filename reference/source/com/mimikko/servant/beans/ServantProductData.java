package com.mimikko.servant.beans;

import def.zt;

/* loaded from: classes2.dex */
public class ServantProductData {

    @zt("ServantAppearance")
    private ServantAppearance appearance;

    @zt("ServantPackId")
    private String id;

    @zt("ServantMotionPackage")
    private ServantMotionPackage motionPackage;

    @zt("ResourcePath")
    private String resource;

    @zt("ServantId")
    private String servantId;

    @zt("ServantPackType")
    private int type;

    @zt("ServantVoicePackage")
    private ServantVoicePackage voicePackage;

    public String getId() {
        return this.id;
    }

    public void setId(String str) {
        this.id = str;
    }

    public int getType() {
        return this.type;
    }

    public void setType(int i) {
        this.type = i;
    }

    public String getServantId() {
        return this.servantId;
    }

    public void setServantId(String str) {
        this.servantId = str;
    }

    public ServantAppearance getAppearance() {
        return this.appearance;
    }

    public void setAppearance(ServantAppearance servantAppearance) {
        this.appearance = servantAppearance;
    }

    public ServantMotionPackage getMotionPackage() {
        return this.motionPackage;
    }

    public void setMotionPackage(ServantMotionPackage servantMotionPackage) {
        this.motionPackage = servantMotionPackage;
    }

    public ServantVoicePackage getVoicePackage() {
        return this.voicePackage;
    }

    public void setVoicePackage(ServantVoicePackage servantVoicePackage) {
        this.voicePackage = servantVoicePackage;
    }

    public String getResource() {
        return this.resource;
    }

    public void setResource(String str) {
        this.resource = str;
    }

    public String toString() {
        return "ServantProductData{id='" + this.id + "', type=" + this.type + ", servantId='" + this.servantId + "', appearance=" + this.appearance + ", motionPackage=" + this.motionPackage + ", voicePackage=" + this.voicePackage + ", resource='" + this.resource + "'}";
    }
}
