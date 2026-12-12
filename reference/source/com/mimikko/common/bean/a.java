package com.mimikko.common.bean;

import com.umeng.socialize.sina.params.ShareRequestParam;
import def.aub;
import def.zt;

/* compiled from: BanInfo.java */
/* loaded from: classes.dex */
public class a {

    @zt(ShareRequestParam.REQ_PARAM_SOURCE)
    private String bHG;

    @zt("playtime")
    private String bHH;

    @zt("isSubscribable")
    private boolean bHI;

    @zt("episode")
    private String bHJ;
    private boolean bHK;
    private boolean bHL;

    @zt(aub.bOS)
    private String cover;

    @zt("description")
    private String description;

    @zt("id")
    private String id;

    @zt("status")
    private int status;

    @zt("title")
    private String title;

    @zt("url")
    private String url;

    @zt("weekday")
    private int weekday;

    public a(String str) {
        this.description = str;
    }

    public String getId() {
        return this.id;
    }

    public void setId(String str) {
        this.id = str;
    }

    public String getTitle() {
        return this.title;
    }

    public void setTitle(String str) {
        this.title = str;
    }

    public String getCover() {
        return this.cover;
    }

    public void setCover(String str) {
        this.cover = str;
    }

    public int Xs() {
        return this.weekday;
    }

    public void jg(int i) {
        this.weekday = i;
    }

    public String getSource() {
        return this.bHG;
    }

    public void eq(String str) {
        this.bHG = str;
    }

    public String getUrl() {
        return this.url;
    }

    public void setUrl(String str) {
        this.url = str;
    }

    public String Xt() {
        return this.bHH;
    }

    public void er(String str) {
        this.bHH = str;
    }

    public boolean Xu() {
        return this.bHI;
    }

    public void cB(boolean z) {
        this.bHI = z;
    }

    public String Xv() {
        return this.bHJ;
    }

    public void es(String str) {
        this.bHJ = str;
    }

    public int getStatus() {
        return this.status;
    }

    public void setStatus(int i) {
        this.status = i;
    }

    public boolean Xw() {
        return this.bHK;
    }

    public void cC(boolean z) {
        this.bHK = z;
    }

    public String toString() {
        return "Ban{id='" + this.id + "', title='" + this.title + "', cover='" + this.cover + "', description='" + this.description + "', source='" + this.bHG + "', url='" + this.url + "', weekday=" + this.weekday + ", playtime='" + this.bHH + "', isSubscribable=" + this.bHI + ", episode='" + this.bHJ + "', status=" + this.status + '}';
    }

    public String getDescription() {
        return this.description;
    }

    public void setDescription(String str) {
        this.description = str;
    }

    public boolean Xx() {
        return this.bHL;
    }

    public void cD(boolean z) {
        this.bHL = z;
    }
}
