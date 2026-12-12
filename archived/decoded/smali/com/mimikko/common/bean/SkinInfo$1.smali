.class final Lcom/mimikko/common/bean/SkinInfo$1;
.super Ljava/lang/Object;
.source "SkinInfo.java"

# interfaces
.implements Landroid/os/Parcelable$Creator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mimikko/common/bean/SkinInfo;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Landroid/os/Parcelable$Creator<",
        "Lcom/mimikko/common/bean/SkinInfo;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 114
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public synthetic createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;
    .locals 0

    .line 114
    invoke-virtual {p0, p1}, Lcom/mimikko/common/bean/SkinInfo$1;->u(Landroid/os/Parcel;)Lcom/mimikko/common/bean/SkinInfo;

    move-result-object p1

    return-object p1
.end method

.method public ji(I)[Lcom/mimikko/common/bean/SkinInfo;
    .locals 0

    .line 122
    new-array p1, p1, [Lcom/mimikko/common/bean/SkinInfo;

    return-object p1
.end method

.method public synthetic newArray(I)[Ljava/lang/Object;
    .locals 0

    .line 114
    invoke-virtual {p0, p1}, Lcom/mimikko/common/bean/SkinInfo$1;->ji(I)[Lcom/mimikko/common/bean/SkinInfo;

    move-result-object p1

    return-object p1
.end method

.method public u(Landroid/os/Parcel;)Lcom/mimikko/common/bean/SkinInfo;
    .locals 1

    .line 117
    new-instance v0, Lcom/mimikko/common/bean/SkinInfo;

    invoke-direct {v0, p1}, Lcom/mimikko/common/bean/SkinInfo;-><init>(Landroid/os/Parcel;)V

    return-object v0
.end method
