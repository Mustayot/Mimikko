package com.mimikko.user.beans;

import android.os.Parcel;
import android.os.Parcelable;
import com.google.gson.e;
import com.mimikko.common.network.d;
import com.mimikko.user.enums.AuthType;
import def.zt;

/* loaded from: classes2.dex */
public class OAuthPayload implements Parcelable, d {
    public static final Parcelable.Creator<OAuthPayload> CREATOR = new Parcelable.Creator<OAuthPayload>() { // from class: com.mimikko.user.beans.OAuthPayload.1
        /* JADX WARN: Can't rename method to resolve collision */
        @Override // android.os.Parcelable.Creator
        public OAuthPayload createFromParcel(Parcel parcel) {
            return new OAuthPayload(parcel);
        }

        /* JADX WARN: Can't rename method to resolve collision */
        @Override // android.os.Parcelable.Creator
        public OAuthPayload[] newArray(int i) {
            return new OAuthPayload[i];
        }
    };

    @zt("AccessToken")
    private String accessToken;

    @zt("OpenId")
    private String openId;

    @zt("Type")
    private int type;

    @Override // android.os.Parcelable
    public int describeContents() {
        return 0;
    }

    public OAuthPayload(AuthType authType, String str, String str2) {
        this.type = authType.ordinal();
        this.openId = str;
        this.accessToken = str2;
    }

    protected OAuthPayload(Parcel parcel) {
        this.type = parcel.readInt();
        this.openId = parcel.readString();
        this.accessToken = parcel.readString();
    }

    public int getType() {
        return this.type;
    }

    public void setType(int i) {
        this.type = i;
    }

    public AuthType getAuthType() {
        return AuthType.values()[this.type];
    }

    public void setAuthType(AuthType authType) {
        this.type = authType.ordinal();
    }

    public String getOpenId() {
        return this.openId;
    }

    public void setOpenId(String str) {
        this.openId = str;
    }

    public String getAccessToken() {
        return this.accessToken;
    }

    public void setAccessToken(String str) {
        this.accessToken = str;
    }

    @Override // com.mimikko.common.network.d
    public String toJson() {
        return new e().W(this);
    }

    @Override // android.os.Parcelable
    public void writeToParcel(Parcel parcel, int i) {
        parcel.writeInt(this.type);
        parcel.writeString(this.openId);
        parcel.writeString(this.accessToken);
    }
}
