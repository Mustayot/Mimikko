package com.tencent.sonic.sdk;

import android.os.Bundle;
import java.util.HashMap;

/* loaded from: classes2.dex */
public abstract class SonicSessionClient {
    private SonicSession session;

    public void clearHistory() {
    }

    public abstract void loadDataWithBaseUrl(String str, String str2, String str3, String str4, String str5);

    public abstract void loadDataWithBaseUrlAndHeader(String str, String str2, String str3, String str4, String str5, HashMap<String, String> hashMap);

    public abstract void loadUrl(String str, Bundle bundle);

    public void clientReady() {
        if (this.session != null) {
            this.session.onClientReady();
        }
    }

    public Object requestResource(String str) {
        if (this.session != null) {
            return this.session.onClientRequestResource(str);
        }
        return null;
    }

    public void getDiffData(SonicDiffDataCallback sonicDiffDataCallback) {
        if (this.session != null) {
            this.session.onWebReady(sonicDiffDataCallback);
        }
    }

    public void pageFinish(String str) {
        if (this.session != null) {
            this.session.onClientPageFinished(str);
        }
    }

    public void bindSession(SonicSession sonicSession) {
        this.session = sonicSession;
    }
}
