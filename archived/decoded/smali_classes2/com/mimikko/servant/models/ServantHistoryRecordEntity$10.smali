.class final Lcom/mimikko/servant/models/ServantHistoryRecordEntity$10;
.super Ljava/lang/Object;
.source "ServantHistoryRecordEntity.java"

# interfaces
.implements Ldef/btu;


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
        "Ldef/btu<",
        "Lcom/mimikko/servant/models/ServantHistoryRecordEntity;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 174
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public get()Lcom/mimikko/servant/models/ServantHistoryRecordEntity;
    .locals 1

    .line 177
    new-instance v0, Lcom/mimikko/servant/models/ServantHistoryRecordEntity;

    invoke-direct {v0}, Lcom/mimikko/servant/models/ServantHistoryRecordEntity;-><init>()V

    return-object v0
.end method

.method public bridge synthetic get()Ljava/lang/Object;
    .locals 1

    .line 174
    invoke-virtual {p0}, Lcom/mimikko/servant/models/ServantHistoryRecordEntity$10;->get()Lcom/mimikko/servant/models/ServantHistoryRecordEntity;

    move-result-object v0

    return-object v0
.end method
