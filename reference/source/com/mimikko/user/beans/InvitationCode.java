package com.mimikko.user.beans;

import com.alipay.sdk.util.i;
import def.zt;

/* loaded from: classes2.dex */
public class InvitationCode {

    @zt("CreationTime")
    private String creationTime;

    @zt("ExpireTime")
    private String expireTime;

    @zt("InvitationCodeDescription")
    private String invitationCodeDescription;

    @zt("InvitationCodeId")
    private String invitationCodeId;

    @zt("InvitationCodeName")
    private String invitationCodeName;

    @zt("InvitationCodeType")
    private Object invitationCodeType;

    @zt("InvitationCodeTypeId")
    private String invitationCodeTypeId;

    @zt("IsUsed")
    private boolean isUsed;

    @zt("LastModifyTime")
    private String lastModifyTime;

    @zt("OthersUserId")
    private String othersUserId;

    @zt("Status")
    private String status;

    @zt("UserId")
    private String userId;

    public void setStatus(String str) {
        this.status = str;
    }

    public String getStatus() {
        return this.status;
    }

    public void setInvitationCodeType(Object obj) {
        this.invitationCodeType = obj;
    }

    public Object getInvitationCodeType() {
        return this.invitationCodeType;
    }

    public void setOthersUserId(String str) {
        this.othersUserId = str;
    }

    public String getOthersUserId() {
        return this.othersUserId;
    }

    public void setInvitationCodeTypeId(String str) {
        this.invitationCodeTypeId = str;
    }

    public String getInvitationCodeTypeId() {
        return this.invitationCodeTypeId;
    }

    public void setInvitationCodeDescription(String str) {
        this.invitationCodeDescription = str;
    }

    public String getInvitationCodeDescription() {
        return this.invitationCodeDescription;
    }

    public void setInvitationCodeId(String str) {
        this.invitationCodeId = str;
    }

    public String getInvitationCodeId() {
        return this.invitationCodeId;
    }

    public void setUserId(String str) {
        this.userId = str;
    }

    public String getUserId() {
        return this.userId;
    }

    public void setCreationTime(String str) {
        this.creationTime = str;
    }

    public String getCreationTime() {
        return this.creationTime;
    }

    public void setIsUsed(boolean z) {
        this.isUsed = z;
    }

    public boolean isIsUsed() {
        return this.isUsed;
    }

    public void setInvitationCodeName(String str) {
        this.invitationCodeName = str;
    }

    public String getInvitationCodeName() {
        return this.invitationCodeName;
    }

    public void setExpireTime(String str) {
        this.expireTime = str;
    }

    public String getExpireTime() {
        return this.expireTime;
    }

    public void setLastModifyTime(String str) {
        this.lastModifyTime = str;
    }

    public String getLastModifyTime() {
        return this.lastModifyTime;
    }

    public String toString() {
        return "InvitationCode{status = '" + this.status + "',invitationCodeType = '" + this.invitationCodeType + "',othersUserId = '" + this.othersUserId + "',invitationCodeTypeId = '" + this.invitationCodeTypeId + "',invitationCodeDescription = '" + this.invitationCodeDescription + "',invitationCodeId = '" + this.invitationCodeId + "',userId = '" + this.userId + "',creationTime = '" + this.creationTime + "',isUsed = '" + this.isUsed + "',invitationCodeName = '" + this.invitationCodeName + "',expireTime = '" + this.expireTime + "',lastModifyTime = '" + this.lastModifyTime + '\'' + i.d;
    }
}
