package com.mimikko.mimikkoui.information_feature.function.dailyshare;

import def.zt;

/* compiled from: DailyShareModel.java */
/* loaded from: classes2.dex */
public class a {

    @zt("cover_image")
    private String ciq;

    @zt("publication_date")
    private String cir;

    @zt("id")
    private String id;

    @zt("title")
    private String title;

    public String ahq() {
        return this.ciq;
    }

    public void gh(String str) {
        this.ciq = str;
    }

    public String getId() {
        return this.id;
    }

    public void setId(String str) {
        this.id = str;
    }

    public String ahr() {
        return this.cir;
    }

    public void gi(String str) {
        this.cir = str;
    }

    public String getTitle() {
        return this.title;
    }

    public void setTitle(String str) {
        this.title = str;
    }

    public String toString() {
        return "DailyShareModel{image='" + this.ciq + "', id='" + this.id + "', publicationDate='" + this.cir + "', title='" + this.title + "'}";
    }
}
