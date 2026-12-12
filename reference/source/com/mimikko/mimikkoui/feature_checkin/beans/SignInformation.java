package com.mimikko.mimikkoui.feature_checkin.beans;

import def.zt;

/* loaded from: classes.dex */
public class SignInformation {

    @zt("GetCoin")
    private int coins;

    @zt("date")
    private String date;

    @zt("Description")
    private String description;

    @zt("GetExp")
    private int exp;

    @zt("Name")
    private String name;

    @zt("PictureUrl")
    private String pictureUrl;

    @zt("Reward")
    private int reward;

    @zt("signTime")
    private long signTime;

    public int getReward() {
        return this.reward;
    }

    public void setReward(int i) {
        this.reward = i;
    }

    public String getDescription() {
        return this.description;
    }

    public void setDescription(String str) {
        this.description = str;
    }

    public String getPictureUrl() {
        return this.pictureUrl;
    }

    public void setPictureUrl(String str) {
        this.pictureUrl = str;
    }

    public String getName() {
        return this.name;
    }

    public void setName(String str) {
        this.name = str;
    }

    public String getDate() {
        return this.date;
    }

    public void setDate(String str) {
        this.date = str;
    }

    public int getCoins() {
        return this.coins;
    }

    public void setCoins(int i) {
        this.coins = i;
    }

    public int getExp() {
        return this.exp;
    }

    public void setExp(int i) {
        this.exp = i;
    }

    public long getSignTime() {
        return this.signTime;
    }

    public void setSignTime(long j) {
        this.signTime = j;
    }

    public String toString() {
        return "SignInformation{reward=" + this.reward + ", description='" + this.description + "', pictureUrl='" + this.pictureUrl + "', name='" + this.name + "', date='" + this.date + "', coins=" + this.coins + ", exp=" + this.exp + ", signTime=" + this.signTime + '}';
    }
}
