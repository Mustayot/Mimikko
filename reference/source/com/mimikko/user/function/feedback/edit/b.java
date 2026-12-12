package com.mimikko.user.function.feedback.edit;

import android.text.TextUtils;
import com.google.gson.e;
import java.util.ArrayList;
import java.util.List;

/* compiled from: FeedbackData.java */
/* loaded from: classes2.dex */
public class b {
    public static final int doo = 0;
    public static final int dop = 1;
    public static final int doq = 2;
    private List<c> dec;
    private String dor;
    private String dos;
    private String dot;
    private String dou;
    private String dov;
    private String dow;
    private String dox;
    private String doy;
    private String email;
    private int feedbackType;
    private String module;
    private String phone;
    private String versionName;

    public b() {
    }

    public b(int i, String str, List<c> list, String str2, String str3, String str4, String str5) {
        this.feedbackType = i;
        this.dor = str;
        this.dec = list;
        this.dos = str2;
        this.phone = str3;
        this.email = str4;
        this.module = str5;
    }

    public b(int i, String str, List<c> list, String str2, String str3, String str4, String str5, String str6, String str7, String str8, String str9, String str10, String str11, String str12) {
        this.feedbackType = i;
        this.dor = str;
        this.dec = list;
        this.dos = str2;
        this.phone = str3;
        this.email = str4;
        this.module = str5;
        this.dot = str6;
        this.versionName = str7;
        this.dou = str8;
        this.dow = str10;
        this.dox = str11;
        this.doy = str12;
        this.dov = str9;
    }

    public int azV() {
        return this.feedbackType;
    }

    public void oU(int i) {
        this.feedbackType = i;
    }

    public String azW() {
        return TextUtils.isEmpty(this.dor) ? "" : this.dor;
    }

    public void ks(String str) {
        this.dor = str;
    }

    public List<c> getFiles() {
        return this.dec == null ? new ArrayList() : this.dec;
    }

    public void bm(List<c> list) {
        this.dec = list;
    }

    public String azX() {
        return TextUtils.isEmpty(this.dos) ? "" : this.dos;
    }

    public void kx(String str) {
        this.dos = str;
    }

    public String getPhone() {
        return TextUtils.isEmpty(this.phone) ? "" : this.phone;
    }

    public void setPhone(String str) {
        this.phone = str;
    }

    public String getEmail() {
        return TextUtils.isEmpty(this.email) ? "" : this.email;
    }

    public void setEmail(String str) {
        this.email = str;
    }

    public String getModule() {
        return TextUtils.isEmpty(this.module) ? "" : this.module;
    }

    public void ky(String str) {
        this.module = str;
    }

    public String azY() {
        return TextUtils.isEmpty(this.dot) ? "" : this.dot;
    }

    public void kz(String str) {
        this.dot = str;
    }

    public String azZ() {
        return TextUtils.isEmpty(this.versionName) ? "" : this.versionName;
    }

    public void kA(String str) {
        this.versionName = str;
    }

    public String aAa() {
        return TextUtils.isEmpty(this.dou) ? "" : this.dou;
    }

    public void kB(String str) {
        this.dou = str;
    }

    public String aAb() {
        return TextUtils.isEmpty(this.dow) ? "" : this.dow;
    }

    public void kC(String str) {
        this.dow = str;
    }

    public String aAc() {
        return TextUtils.isEmpty(this.dox) ? "" : this.dox;
    }

    public void kD(String str) {
        this.dox = str;
    }

    public String aAd() {
        return TextUtils.isEmpty(this.doy) ? "" : this.doy;
    }

    public void kE(String str) {
        this.doy = str;
    }

    public String aAe() {
        return TextUtils.isEmpty(this.dov) ? "" : this.dov;
    }

    public void kF(String str) {
        this.dov = str;
    }

    public String toString() {
        return new e().W(this);
    }
}
