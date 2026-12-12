.class final Lcom/mimikko/servant/models/ServantHistoryRecordEntity$11;
.super Ljava/lang/Object;
.source "ServantHistoryRecordEntity.java"

# interfaces
.implements Landroid/os/Parcelable$Creator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mimikko/servant/models/ServantHistoryRecordEntity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Landroid/os/Parcelable$Creator<",
        "Lcom/mimikko/servant/models/ServantHistoryRecordEntity;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 192
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public createFromParcel(Landroid/os/Parcel;)Lcom/mimikko/servant/models/ServantHistoryRecordEntity;
    .locals 1

    .line 195
    invoke-static {}, Lcom/mimikko/servant/models/ServantHistoryRecordEntity;->access$900()Ldef/bor;

    move-result-object v0

    invoke-virtual {v0, p1}, Ldef/bor;->M(Landroid/os/Parcel;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/mimikko/servant/models/ServantHistoryRecordEntity;

    return-object p1
.end method

.method public bridge synthetic createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;
    .locals 0

    .line 192
    invoke-virtual {p0, p1}, Lcom/mimikko/servant/models/ServantHistoryRecordEntity$11;->createFromParcel(Landroid/os/Parcel;)Lcom/mimikko/servant/models/ServantHistoryRecordEntity;

    move-result-object p1

    return-object p1
.end method

.method public newArray(I)[Lcom/mimikko/servant/models/ServantHistoryRecordEntity;
    .locals 0

    .line 200
    new-array p1, p1, [Lcom/mimikko/servant/models/ServantHistoryRecordEntity;

    return-object p1
.end method

.method public bridge synthetic newArray(I)[Ljava/lang/Object;
    .locals 0

    .line 192
    invoke-virtual {p0, p1}, Lcom/mimikko/servant/models/ServantHistoryRecordEntity$11;->newArray(I)[Lcom/mimikko/servant/models/ServantHistoryRecordEntity;

    move-result-object p1

    return-object p1
.end method
