package com.pingplusplus.android;

import com.pingplusplus.android.PingppDataCollection;

/* loaded from: classes2.dex */
public class PingppObject {
    public String currentChannel;
    public PingppDataCollection dataCollection;
    public boolean ignoreResultUrl;
    public boolean ignoreTitleBar;
    public boolean isOne;
    public d pingppQPayHandler;
    public j pingppWxHandler;
    public int qpayErrCode;
    public String qpayScheme;
    public String qqAppId;
    public PingppDataCollection.b sdkType;
    public String wxAppId;
    public int wxErrCode;

    private static class b {
        private static final PingppObject a = new PingppObject();
    }

    private PingppObject() {
        this.wxAppId = null;
        this.qqAppId = null;
        this.currentChannel = null;
        this.pingppWxHandler = null;
        this.pingppQPayHandler = null;
        this.wxErrCode = -10;
        this.qpayErrCode = -10;
        this.sdkType = PingppDataCollection.b.SDK;
        this.qpayScheme = null;
        this.ignoreResultUrl = true;
        this.ignoreTitleBar = true;
    }

    public static PingppObject getInstance() {
        return b.a;
    }
}
