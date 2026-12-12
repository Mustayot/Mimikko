.class final Lcom/mimikko/servant/models/ServantHistoryRecordEntity$8;
.super Ljava/lang/Object;
.source "ServantHistoryRecordEntity.java"

# interfaces
.implements Lio/requery/proxy/y;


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
        "Lio/requery/proxy/y<",
        "Lcom/mimikko/servant/models/ServantHistoryRecordEntity;",
        "Ljava/lang/String;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 137
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic get(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 137
    check-cast p1, Lcom/mimikko/servant/models/ServantHistoryRecordEntity;

    invoke-virtual {p0, p1}, Lcom/mimikko/servant/models/ServantHistoryRecordEntity$8;->get(Lcom/mimikko/servant/models/ServantHistoryRecordEntity;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public get(Lcom/mimikko/servant/models/ServantHistoryRecordEntity;)Ljava/lang/String;
    .locals 0

    .line 140
    invoke-static {p1}, Lcom/mimikko/servant/models/ServantHistoryRecordEntity;->access$700(Lcom/mimikko/servant/models/ServantHistoryRecordEntity;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public set(Lcom/mimikko/servant/models/ServantHistoryRecordEntity;Ljava/lang/String;)V
    .locals 0

    .line 145
    invoke-static {p1, p2}, Lcom/mimikko/servant/models/ServantHistoryRecordEntity;->access$702(Lcom/mimikko/servant/models/ServantHistoryRecordEntity;Ljava/lang/String;)Ljava/lang/String;

    return-void
.end method

.method public bridge synthetic set(Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 0

    .line 137
    check-cast p1, Lcom/mimikko/servant/models/ServantHistoryRecordEntity;

    check-cast p2, Ljava/lang/String;

    invoke-virtual {p0, p1, p2}, Lcom/mimikko/servant/models/ServantHistoryRecordEntity$8;->set(Lcom/mimikko/servant/models/ServantHistoryRecordEntity;Ljava/lang/String;)V

    return-void
.end method
