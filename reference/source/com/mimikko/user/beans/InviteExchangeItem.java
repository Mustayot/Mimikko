package com.mimikko.user.beans;

import def.zt;

/* loaded from: classes2.dex */
public class InviteExchangeItem {
    boolean hasExchange = false;

    @zt("Decription")
    String name;

    @zt("NeedInvitationCount")
    int needExchangeCount;

    @zt("Url")
    String url;

    @zt("InvitationExchangeItemId")
    String userInvitationExchangeId;

    public String getName() {
        return this.name;
    }

    public void setName(String str) {
        this.name = str;
    }

    public boolean isHasExchange() {
        return this.hasExchange;
    }

    public void setHasExchange(boolean z) {
        this.hasExchange = z;
    }

    public String getUserInvitationExchangeId() {
        return this.userInvitationExchangeId;
    }

    public String getUrl() {
        return this.url;
    }

    public int getNeedExchangeCount() {
        return this.needExchangeCount;
    }
}
