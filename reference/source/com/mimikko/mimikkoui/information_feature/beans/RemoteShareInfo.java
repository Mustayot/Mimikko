package com.mimikko.mimikkoui.information_feature.beans;

import com.alipay.sdk.widget.j;
import def.ckb;
import kotlin.s;

/* compiled from: RemoteShareInfo.kt */
@s(aMA = {1, 1, 13}, aMB = {1, 0, 3}, aMC = {"\u0000\u001c\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0002\n\u0002\u0010\u000e\n\u0002\b\u000e\n\u0002\u0010\b\n\u0002\b\u0005\u0018\u00002\u00020\u0001B\u0005¢\u0006\u0002\u0010\u0002R\u001c\u0010\u0003\u001a\u0004\u0018\u00010\u0004X\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\u0005\u0010\u0006\"\u0004\b\u0007\u0010\bR\u001c\u0010\t\u001a\u0004\u0018\u00010\u0004X\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\n\u0010\u0006\"\u0004\b\u000b\u0010\bR\u001c\u0010\f\u001a\u0004\u0018\u00010\u0004X\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\r\u0010\u0006\"\u0004\b\u000e\u0010\bR\u001c\u0010\u000f\u001a\u0004\u0018\u00010\u0004X\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\u0010\u0010\u0006\"\u0004\b\u0011\u0010\bR\u001a\u0010\u0012\u001a\u00020\u0013X\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\u0014\u0010\u0015\"\u0004\b\u0016\u0010\u0017¨\u0006\u0018"}, aMD = {"Lcom/mimikko/mimikkoui/information_feature/beans/RemoteShareInfo;", "", "()V", "description", "", "getDescription", "()Ljava/lang/String;", "setDescription", "(Ljava/lang/String;)V", "id", "getId", "setId", "pictureUrl", "getPictureUrl", "setPictureUrl", "title", "getTitle", j.d, "type", "", "getType", "()I", "setType", "(I)V", "information_feature_release"}, k = 1)
/* loaded from: classes2.dex */
public final class RemoteShareInfo {

    @ckb
    private String description;

    @ckb
    private String id;

    @ckb
    private String pictureUrl;

    @ckb
    private String title;
    private int type;

    @ckb
    public final String getTitle() {
        return this.title;
    }

    public final void setTitle(@ckb String str) {
        this.title = str;
    }

    @ckb
    public final String getDescription() {
        return this.description;
    }

    public final void setDescription(@ckb String str) {
        this.description = str;
    }

    @ckb
    public final String getPictureUrl() {
        return this.pictureUrl;
    }

    public final void setPictureUrl(@ckb String str) {
        this.pictureUrl = str;
    }

    public final int getType() {
        return this.type;
    }

    public final void setType(int i) {
        this.type = i;
    }

    @ckb
    public final String getId() {
        return this.id;
    }

    public final void setId(@ckb String str) {
        this.id = str;
    }
}
