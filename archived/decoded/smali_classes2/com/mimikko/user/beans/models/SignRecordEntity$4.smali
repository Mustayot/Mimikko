.class final Lcom/mimikko/user/beans/models/SignRecordEntity$4;
.super Ljava/lang/Object;
.source "SignRecordEntity.java"

# interfaces
.implements Lio/requery/proxy/q;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mimikko/user/beans/models/SignRecordEntity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lio/requery/proxy/q<",
        "Lcom/mimikko/user/beans/models/SignRecordEntity;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 56
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public get(Lcom/mimikko/user/beans/models/SignRecordEntity;)Ljava/lang/Long;
    .locals 2

    .line 59
    iget-wide v0, p1, Lcom/mimikko/user/beans/models/SignRecordEntity;->serverTime:J

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic get(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 56
    check-cast p1, Lcom/mimikko/user/beans/models/SignRecordEntity;

    invoke-virtual {p0, p1}, Lcom/mimikko/user/beans/models/SignRecordEntity$4;->get(Lcom/mimikko/user/beans/models/SignRecordEntity;)Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public getLong(Lcom/mimikko/user/beans/models/SignRecordEntity;)J
    .locals 2

    .line 69
    iget-wide v0, p1, Lcom/mimikko/user/beans/models/SignRecordEntity;->serverTime:J

    return-wide v0
.end method

.method public bridge synthetic getLong(Ljava/lang/Object;)J
    .locals 2

    .line 56
    check-cast p1, Lcom/mimikko/user/beans/models/SignRecordEntity;

    invoke-virtual {p0, p1}, Lcom/mimikko/user/beans/models/SignRecordEntity$4;->getLong(Lcom/mimikko/user/beans/models/SignRecordEntity;)J

    move-result-wide v0

    return-wide v0
.end method

.method public set(Lcom/mimikko/user/beans/models/SignRecordEntity;Ljava/lang/Long;)V
    .locals 2

    .line 64
    invoke-virtual {p2}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    iput-wide v0, p1, Lcom/mimikko/user/beans/models/SignRecordEntity;->serverTime:J

    return-void
.end method

.method public bridge synthetic set(Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 0

    .line 56
    check-cast p1, Lcom/mimikko/user/beans/models/SignRecordEntity;

    check-cast p2, Ljava/lang/Long;

    invoke-virtual {p0, p1, p2}, Lcom/mimikko/user/beans/models/SignRecordEntity$4;->set(Lcom/mimikko/user/beans/models/SignRecordEntity;Ljava/lang/Long;)V

    return-void
.end method

.method public setLong(Lcom/mimikko/user/beans/models/SignRecordEntity;J)V
    .locals 0

    .line 74
    iput-wide p2, p1, Lcom/mimikko/user/beans/models/SignRecordEntity;->serverTime:J

    return-void
.end method

.method public bridge synthetic setLong(Ljava/lang/Object;J)V
    .locals 0

    .line 56
    check-cast p1, Lcom/mimikko/user/beans/models/SignRecordEntity;

    invoke-virtual {p0, p1, p2, p3}, Lcom/mimikko/user/beans/models/SignRecordEntity$4;->setLong(Lcom/mimikko/user/beans/models/SignRecordEntity;J)V

    return-void
.end method
