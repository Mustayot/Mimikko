.class final Lcom/mimikko/common/bean/ShareInfo$1;
.super Ljava/lang/Object;
.source "ShareInfo.java"

# interfaces
.implements Landroid/os/Parcelable$Creator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mimikko/common/bean/ShareInfo;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Landroid/os/Parcelable$Creator<",
        "Lcom/mimikko/common/bean/ShareInfo;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 33
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public synthetic createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;
    .locals 0

    .line 33
    invoke-virtual {p0, p1}, Lcom/mimikko/common/bean/ShareInfo$1;->t(Landroid/os/Parcel;)Lcom/mimikko/common/bean/ShareInfo;

    move-result-object p1

    return-object p1
.end method

.method public jh(I)[Lcom/mimikko/common/bean/ShareInfo;
    .locals 0

    .line 41
    new-array p1, p1, [Lcom/mimikko/common/bean/ShareInfo;

    return-object p1
.end method

.method public synthetic newArray(I)[Ljava/lang/Object;
    .locals 0

    .line 33
    invoke-virtual {p0, p1}, Lcom/mimikko/common/bean/ShareInfo$1;->jh(I)[Lcom/mimikko/common/bean/ShareInfo;

    move-result-object p1

    return-object p1
.end method

.method public t(Landroid/os/Parcel;)Lcom/mimikko/common/bean/ShareInfo;
    .locals 1

    .line 36
    new-instance v0, Lcom/mimikko/common/bean/ShareInfo;

    invoke-direct {v0, p1}, Lcom/mimikko/common/bean/ShareInfo;-><init>(Landroid/os/Parcel;)V

    return-object v0
.end method
