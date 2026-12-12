.class final Lcom/mimikko/servant/models/ServantHistoryRecordEntity$4;
.super Ljava/lang/Object;
.source "ServantHistoryRecordEntity.java"

# interfaces
.implements Lio/requery/proxy/q;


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
        "Lio/requery/proxy/q<",
        "Lcom/mimikko/servant/models/ServantHistoryRecordEntity;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 60
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public get(Lcom/mimikko/servant/models/ServantHistoryRecordEntity;)Ljava/lang/Long;
    .locals 2

    .line 63
    invoke-static {p1}, Lcom/mimikko/servant/models/ServantHistoryRecordEntity;->access$300(Lcom/mimikko/servant/models/ServantHistoryRecordEntity;)J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic get(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 60
    check-cast p1, Lcom/mimikko/servant/models/ServantHistoryRecordEntity;

    invoke-virtual {p0, p1}, Lcom/mimikko/servant/models/ServantHistoryRecordEntity$4;->get(Lcom/mimikko/servant/models/ServantHistoryRecordEntity;)Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public getLong(Lcom/mimikko/servant/models/ServantHistoryRecordEntity;)J
    .locals 2

    .line 75
    invoke-static {p1}, Lcom/mimikko/servant/models/ServantHistoryRecordEntity;->access$300(Lcom/mimikko/servant/models/ServantHistoryRecordEntity;)J

    move-result-wide v0

    return-wide v0
.end method

.method public bridge synthetic getLong(Ljava/lang/Object;)J
    .locals 2

    .line 60
    check-cast p1, Lcom/mimikko/servant/models/ServantHistoryRecordEntity;

    invoke-virtual {p0, p1}, Lcom/mimikko/servant/models/ServantHistoryRecordEntity$4;->getLong(Lcom/mimikko/servant/models/ServantHistoryRecordEntity;)J

    move-result-wide v0

    return-wide v0
.end method

.method public set(Lcom/mimikko/servant/models/ServantHistoryRecordEntity;Ljava/lang/Long;)V
    .locals 2

    if-eqz p2, :cond_0

    .line 69
    invoke-virtual {p2}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    invoke-static {p1, v0, v1}, Lcom/mimikko/servant/models/ServantHistoryRecordEntity;->access$302(Lcom/mimikko/servant/models/ServantHistoryRecordEntity;J)J

    :cond_0
    return-void
.end method

.method public bridge synthetic set(Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 0

    .line 60
    check-cast p1, Lcom/mimikko/servant/models/ServantHistoryRecordEntity;

    check-cast p2, Ljava/lang/Long;

    invoke-virtual {p0, p1, p2}, Lcom/mimikko/servant/models/ServantHistoryRecordEntity$4;->set(Lcom/mimikko/servant/models/ServantHistoryRecordEntity;Ljava/lang/Long;)V

    return-void
.end method

.method public setLong(Lcom/mimikko/servant/models/ServantHistoryRecordEntity;J)V
    .locals 0

    .line 80
    invoke-static {p1, p2, p3}, Lcom/mimikko/servant/models/ServantHistoryRecordEntity;->access$302(Lcom/mimikko/servant/models/ServantHistoryRecordEntity;J)J

    return-void
.end method

.method public bridge synthetic setLong(Ljava/lang/Object;J)V
    .locals 0

    .line 60
    check-cast p1, Lcom/mimikko/servant/models/ServantHistoryRecordEntity;

    invoke-virtual {p0, p1, p2, p3}, Lcom/mimikko/servant/models/ServantHistoryRecordEntity$4;->setLong(Lcom/mimikko/servant/models/ServantHistoryRecordEntity;J)V

    return-void
.end method
