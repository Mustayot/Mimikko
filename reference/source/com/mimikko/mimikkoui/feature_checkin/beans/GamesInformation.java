package com.mimikko.mimikkoui.feature_checkin.beans;

import def.zt;
import java.util.Date;

/* loaded from: classes.dex */
public class GamesInformation {

    @zt("ChangeDate")
    private Date changeDate;

    @zt("CreationDate")
    private Date creationDate;

    @zt("Description")
    private String description;

    @zt("Editor")
    private String editor;

    @zt("GameId")
    private String gameId;

    @zt("GameName")
    private String gameName;

    @zt("Platform")
    private String platform;

    @zt("SaleDate")
    private Date saleDate;

    @zt("Url")
    private String url;

    public String getGameId() {
        return this.gameId;
    }

    public void setGameId(String str) {
        this.gameId = str;
    }

    public String getPlatform() {
        return this.platform;
    }

    public void setPlatform(String str) {
        this.platform = str;
    }

    public String getGameName() {
        return this.gameName;
    }

    public void setGameName(String str) {
        this.gameName = str;
    }

    public String getUrl() {
        return this.url;
    }

    public void setUrl(String str) {
        this.url = str;
    }

    public Date getSaleDate() {
        return this.saleDate;
    }

    public void setSaleDate(Date date) {
        this.saleDate = date;
    }

    public String getDescription() {
        return this.description;
    }

    public void setDescription(String str) {
        this.description = str;
    }

    public Date getCreationDate() {
        return this.creationDate;
    }

    public void setCreationDate(Date date) {
        this.creationDate = date;
    }

    public Date getChangeDate() {
        return this.changeDate;
    }

    public void setChangeDate(Date date) {
        this.changeDate = date;
    }

    public String getEditor() {
        return this.editor;
    }

    public void setEditor(String str) {
        this.editor = str;
    }
}
