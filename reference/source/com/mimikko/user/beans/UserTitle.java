package com.mimikko.user.beans;

import def.zt;

/* loaded from: classes2.dex */
public class UserTitle {

    @zt("Access")
    private String access;

    @zt("Description")
    private String description;

    @zt("IconUrl")
    private String iconUrl;

    @zt("MaxSelectCount")
    private int maxSelectCount;

    @zt("Name")
    private String name;

    @zt("IsOwn")
    private boolean own;

    @zt("SelectIndex")
    private int selectIndex;

    @zt("TitleId")
    private String titleId;

    public String getIconUrl() {
        return this.iconUrl;
    }

    public void setIconUrl(String str) {
        this.iconUrl = str;
    }

    public String getDescription() {
        return this.description;
    }

    public void setDescription(String str) {
        this.description = str;
    }

    public boolean isOwn() {
        return this.own;
    }

    public void setOwn(boolean z) {
        this.own = z;
    }

    public String getTitleId() {
        return this.titleId;
    }

    public void setTitleId(String str) {
        this.titleId = str;
    }

    public String getName() {
        return this.name;
    }

    public void setName(String str) {
        this.name = str;
    }

    public int getSelectIndex() {
        return this.selectIndex;
    }

    public void setSelectIndex(int i) {
        this.selectIndex = i;
    }

    public int getMaxSelectCount() {
        return this.maxSelectCount;
    }

    public void setMaxSelectCount(int i) {
        this.maxSelectCount = i;
    }

    public String getAccess() {
        return this.access;
    }

    public void setAccess(String str) {
        this.access = str;
    }

    public String toString() {
        return "UserTitle{iconUrl='" + this.iconUrl + "', description='" + this.description + "', own=" + this.own + ", titleId='" + this.titleId + "', name='" + this.name + "', selectIndex=" + this.selectIndex + ", maxSelectCount=" + this.maxSelectCount + ", access=" + this.access + '}';
    }

    public int hashCode() {
        return this.iconUrl.hashCode();
    }

    public boolean equals(Object obj) {
        if (obj == this) {
            return true;
        }
        if (obj instanceof UserTitle) {
            return this.iconUrl.equals(((UserTitle) obj).iconUrl);
        }
        return false;
    }
}
