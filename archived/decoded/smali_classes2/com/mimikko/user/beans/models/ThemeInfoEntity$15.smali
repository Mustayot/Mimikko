.class final Lcom/mimikko/user/beans/models/ThemeInfoEntity$15;
.super Ljava/lang/Object;
.source "ThemeInfoEntity.java"

# interfaces
.implements Landroid/os/Parcelable$Creator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mimikko/user/beans/models/ThemeInfoEntity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Landroid/os/Parcelable$Creator<",
        "Lcom/mimikko/user/beans/models/ThemeInfoEntity;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 285
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public createFromParcel(Landroid/os/Parcel;)Lcom/mimikko/user/beans/models/ThemeInfoEntity;
    .locals 1

    .line 288
    invoke-static {}, Lcom/mimikko/user/beans/models/ThemeInfoEntity;->access$700()Ldef/bor;

    move-result-object v0

    invoke-virtual {v0, p1}, Ldef/bor;->M(Landroid/os/Parcel;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/mimikko/user/beans/models/ThemeInfoEntity;

    return-object p1
.end method

.method public bridge synthetic createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;
    .locals 0

    .line 285
    invoke-virtual {p0, p1}, Lcom/mimikko/user/beans/models/ThemeInfoEntity$15;->createFromParcel(Landroid/os/Parcel;)Lcom/mimikko/user/beans/models/ThemeInfoEntity;

    move-result-object p1

    return-object p1
.end method

.method public newArray(I)[Lcom/mimikko/user/beans/models/ThemeInfoEntity;
    .locals 0

    .line 293
    new-array p1, p1, [Lcom/mimikko/user/beans/models/ThemeInfoEntity;

    return-object p1
.end method

.method public bridge synthetic newArray(I)[Ljava/lang/Object;
    .locals 0

    .line 285
    invoke-virtual {p0, p1}, Lcom/mimikko/user/beans/models/ThemeInfoEntity$15;->newArray(I)[Lcom/mimikko/user/beans/models/ThemeInfoEntity;

    move-result-object p1

    return-object p1
.end method
