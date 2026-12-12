package com.mimikko.user.beans;

import com.google.gson.e;
import com.mimikko.common.network.d;
import def.zt;

/* loaded from: classes2.dex */
public class PhoneSignInForm implements d {

    @zt("Code")
    private String code;

    @zt("ConfirmPassword")
    private String confirmPassword;

    @zt("InvitationCode")
    private String invitationCode;

    @zt("Password")
    private String password;

    @zt("PhoneNumber")
    private String phone;

    @zt("UserName")
    private String username;

    public PhoneSignInForm(String str, String str2, String str3, String str4, String str5, String str6) {
        this.phone = str;
        this.username = str2;
        this.password = str3;
        this.confirmPassword = str4;
        this.code = str5;
        this.invitationCode = str6;
    }

    public String getPhone() {
        return this.phone;
    }

    public void setPhone(String str) {
        this.phone = str;
    }

    public String getPassword() {
        return this.password;
    }

    public void setPassword(String str) {
        this.password = str;
    }

    public String getCode() {
        return this.code;
    }

    public void setCode(String str) {
        this.code = str;
    }

    public String getUsername() {
        return this.username;
    }

    public void setUsername(String str) {
        this.username = str;
    }

    public String getConfirmPassword() {
        return this.confirmPassword;
    }

    public void setConfirmPassword(String str) {
        this.confirmPassword = str;
    }

    public String getInvitationCode() {
        return this.invitationCode;
    }

    public void setInvitationCode(String str) {
        this.invitationCode = str;
    }

    @Override // com.mimikko.common.network.d
    public String toJson() {
        return new e().W(this);
    }
}
