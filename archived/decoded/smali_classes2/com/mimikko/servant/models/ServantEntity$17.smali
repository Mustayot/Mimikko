.class final Lcom/mimikko/servant/models/ServantEntity$17;
.super Ljava/lang/Object;
.source "ServantEntity.java"

# interfaces
.implements Landroid/os/Parcelable$Creator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mimikko/servant/models/ServantEntity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Landroid/os/Parcelable$Creator<",
        "Lcom/mimikko/servant/models/ServantEntity;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 291
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public createFromParcel(Landroid/os/Parcel;)Lcom/mimikko/servant/models/ServantEntity;
    .locals 1

    .line 294
    invoke-static {}, Lcom/mimikko/servant/models/ServantEntity;->access$1500()Ldef/bor;

    move-result-object v0

    invoke-virtual {v0, p1}, Ldef/bor;->M(Landroid/os/Parcel;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/mimikko/servant/models/ServantEntity;

    return-object p1
.end method

.method public bridge synthetic createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;
    .locals 0

    .line 291
    invoke-virtual {p0, p1}, Lcom/mimikko/servant/models/ServantEntity$17;->createFromParcel(Landroid/os/Parcel;)Lcom/mimikko/servant/models/ServantEntity;

    move-result-object p1

    return-object p1
.end method

.method public newArray(I)[Lcom/mimikko/servant/models/ServantEntity;
    .locals 0

    .line 299
    new-array p1, p1, [Lcom/mimikko/servant/models/ServantEntity;

    return-object p1
.end method

.method public bridge synthetic newArray(I)[Ljava/lang/Object;
    .locals 0

    .line 291
    invoke-virtual {p0, p1}, Lcom/mimikko/servant/models/ServantEntity$17;->newArray(I)[Lcom/mimikko/servant/models/ServantEntity;

    move-result-object p1

    return-object p1
.end method
