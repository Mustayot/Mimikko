package com.liulishuo.filedownloader.services;

import android.annotation.TargetApi;
import android.app.Notification;
import android.content.Context;
import def.ant;
import def.apc;

/* compiled from: ForegroundServiceConfig.java */
@TargetApi(26)
/* loaded from: classes.dex */
public class i {
    private static final String bBd = "filedownloader_channel";
    private static final String bBe = "Filedownloader";
    private static final int bBf = 17301506;
    private int aIU;
    private Notification aIW;
    private String bBa;
    private String bBb;
    private boolean bBc;

    private i() {
    }

    public int Vo() {
        return this.aIU;
    }

    public String Vp() {
        return this.bBa;
    }

    public String Vq() {
        return this.bBb;
    }

    public Notification bE(Context context) {
        if (this.aIW == null) {
            if (apc.bBo) {
                apc.c(this, "build default notification", new Object[0]);
            }
            this.aIW = bF(context);
        }
        return this.aIW;
    }

    public boolean Vr() {
        return this.bBc;
    }

    public void iR(int i) {
        this.aIU = i;
    }

    public void dH(String str) {
        this.bBa = str;
    }

    public void dI(String str) {
        this.bBb = str;
    }

    public void a(Notification notification) {
        this.aIW = notification;
    }

    public void cq(boolean z) {
        this.bBc = z;
    }

    private Notification bF(Context context) {
        String string = context.getString(ant.a.default_filedownloader_notification_title);
        String string2 = context.getString(ant.a.default_filedownloader_notification_content);
        Notification.Builder builder = new Notification.Builder(context, this.bBa);
        builder.setContentTitle(string).setContentText(string2).setSmallIcon(17301506);
        return builder.build();
    }

    public String toString() {
        return "ForegroundServiceConfig{notificationId=" + this.aIU + ", notificationChannelId='" + this.bBa + "', notificationChannelName='" + this.bBb + "', notification=" + this.aIW + ", needRecreateChannelId=" + this.bBc + '}';
    }

    /* compiled from: ForegroundServiceConfig.java */
    public static class a {
        private int aIU;
        private Notification aIW;
        private String bBa;
        private String bBb;
        private boolean bBc;

        public a iS(int i) {
            this.aIU = i;
            return this;
        }

        public a dJ(String str) {
            this.bBa = str;
            return this;
        }

        public a dK(String str) {
            this.bBb = str;
            return this;
        }

        public a b(Notification notification) {
            this.aIW = notification;
            return this;
        }

        public a cr(boolean z) {
            this.bBc = z;
            return this;
        }

        public i Vs() {
            i iVar = new i();
            iVar.dH(this.bBa == null ? i.bBd : this.bBa);
            iVar.dI(this.bBb == null ? i.bBe : this.bBb);
            iVar.iR(this.aIU == 0 ? 17301506 : this.aIU);
            iVar.cq(this.bBc);
            iVar.a(this.aIW);
            return iVar;
        }
    }
}
