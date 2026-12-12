.class public Lcom/mimikko/user/beans/OAuthPayload;
.super Ljava/lang/Object;
.source "OAuthPayload.java"

# interfaces
.implements Landroid/os/Parcelable;
.implements Lcom/mimikko/common/network/d;


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Lcom/mimikko/user/beans/OAuthPayload;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private accessToken:Ljava/lang/String;
    .annotation runtime Ldef/zt;
        value = "AccessToken"
    .end annotation
.end field

.field private openId:Ljava/lang/String;
    .annotation runtime Ldef/zt;
        value = "OpenId"
    .end annotation
.end field

.field private type:I
    .annotation runtime Ldef/zt;
        value = "Type"
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 35
    new-instance v0, Lcom/mimikko/user/beans/OAuthPayload$1;

    invoke-direct {v0}, Lcom/mimikko/user/beans/OAuthPayload$1;-><init>()V

    sput-object v0, Lcom/mimikko/user/beans/OAuthPayload;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method protected constructor <init>(Landroid/os/Parcel;)V
    .locals 1

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 30
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/mimikko/user/beans/OAuthPayload;->type:I

    .line 31
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/user/beans/OAuthPayload;->openId:Ljava/lang/String;

    .line 32
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/mimikko/user/beans/OAuthPayload;->accessToken:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Lcom/mimikko/user/enums/AuthType;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 24
    invoke-virtual {p1}, Lcom/mimikko/user/enums/AuthType;->ordinal()I

    move-result p1

    iput p1, p0, Lcom/mimikko/user/beans/OAuthPayload;->type:I

    .line 25
    iput-object p2, p0, Lcom/mimikko/user/beans/OAuthPayload;->openId:Ljava/lang/String;

    .line 26
    iput-object p3, p0, Lcom/mimikko/user/beans/OAuthPayload;->accessToken:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public describeContents()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public getAccessToken()Ljava/lang/String;
    .locals 1

    .line 73
    iget-object v0, p0, Lcom/mimikko/user/beans/OAuthPayload;->accessToken:Ljava/lang/String;

    return-object v0
.end method

.method public getAuthType()Lcom/mimikko/user/enums/AuthType;
    .locals 2

    .line 56
    invoke-static {}, Lcom/mimikko/user/enums/AuthType;->values()[Lcom/mimikko/user/enums/AuthType;

    move-result-object v0

    iget v1, p0, Lcom/mimikko/user/beans/OAuthPayload;->type:I

    aget-object v0, v0, v1

    return-object v0
.end method

.method public getOpenId()Ljava/lang/String;
    .locals 1

    .line 65
    iget-object v0, p0, Lcom/mimikko/user/beans/OAuthPayload;->openId:Ljava/lang/String;

    return-object v0
.end method

.method public getType()I
    .locals 1

    .line 48
    iget v0, p0, Lcom/mimikko/user/beans/OAuthPayload;->type:I

    return v0
.end method

.method public setAccessToken(Ljava/lang/String;)V
    .locals 0

    .line 77
    iput-object p1, p0, Lcom/mimikko/user/beans/OAuthPayload;->accessToken:Ljava/lang/String;

    return-void
.end method

.method public setAuthType(Lcom/mimikko/user/enums/AuthType;)V
    .locals 0

    .line 60
    invoke-virtual {p1}, Lcom/mimikko/user/enums/AuthType;->ordinal()I

    move-result p1

    iput p1, p0, Lcom/mimikko/user/beans/OAuthPayload;->type:I

    return-void
.end method

.method public setOpenId(Ljava/lang/String;)V
    .locals 0

    .line 69
    iput-object p1, p0, Lcom/mimikko/user/beans/OAuthPayload;->openId:Ljava/lang/String;

    return-void
.end method

.method public setType(I)V
    .locals 0

    .line 52
    iput p1, p0, Lcom/mimikko/user/beans/OAuthPayload;->type:I

    return-void
.end method

.method public toJson()Ljava/lang/String;
    .locals 1

    .line 82
    new-instance v0, Lcom/google/gson/e;

    invoke-direct {v0}, Lcom/google/gson/e;-><init>()V

    invoke-virtual {v0, p0}, Lcom/google/gson/e;->W(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
    .locals 0

    .line 92
    iget p2, p0, Lcom/mimikko/user/beans/OAuthPayload;->type:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 93
    iget-object p2, p0, Lcom/mimikko/user/beans/OAuthPayload;->openId:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 94
    iget-object p2, p0, Lcom/mimikko/user/beans/OAuthPayload;->accessToken:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    return-void
.end method
