.class final Lcom/mimikko/servant/models/ServantHistoryRecordEntity$7;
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
        "Lio/requery/proxy/PropertyState;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 149
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public get(Lcom/mimikko/servant/models/ServantHistoryRecordEntity;)Lio/requery/proxy/PropertyState;
    .locals 0

    .line 152
    invoke-static {p1}, Lcom/mimikko/servant/models/ServantHistoryRecordEntity;->access$600(Lcom/mimikko/servant/models/ServantHistoryRecordEntity;)Lio/requery/proxy/PropertyState;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic get(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 149
    check-cast p1, Lcom/mimikko/servant/models/ServantHistoryRecordEntity;

    invoke-virtual {p0, p1}, Lcom/mimikko/servant/models/ServantHistoryRecordEntity$7;->get(Lcom/mimikko/servant/models/ServantHistoryRecordEntity;)Lio/requery/proxy/PropertyState;

    move-result-object p1

    return-object p1
.end method

.method public set(Lcom/mimikko/servant/models/ServantHistoryRecordEntity;Lio/requery/proxy/PropertyState;)V
    .locals 0

    .line 157
    invoke-static {p1, p2}, Lcom/mimikko/servant/models/ServantHistoryRecordEntity;->access$602(Lcom/mimikko/servant/models/ServantHistoryRecordEntity;Lio/requery/proxy/PropertyState;)Lio/requery/proxy/PropertyState;

    return-void
.end method

.method public bridge synthetic set(Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 0

    .line 149
    check-cast p1, Lcom/mimikko/servant/models/ServantHistoryRecordEntity;

    check-cast p2, Lio/requery/proxy/PropertyState;

    invoke-virtual {p0, p1, p2}, Lcom/mimikko/servant/models/ServantHistoryRecordEntity$7;->set(Lcom/mimikko/servant/models/ServantHistoryRecordEntity;Lio/requery/proxy/PropertyState;)V

    return-void
.end method
