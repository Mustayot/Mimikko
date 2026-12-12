.class final Lcom/mimikko/user/beans/models/SignRecordEntity$2;
.super Ljava/lang/Object;
.source "SignRecordEntity.java"

# interfaces
.implements Lio/requery/proxy/y;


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
        "Lio/requery/proxy/y<",
        "Lcom/mimikko/user/beans/models/SignRecordEntity;",
        "Ljava/lang/Long;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public get(Lcom/mimikko/user/beans/models/SignRecordEntity;)Ljava/lang/Long;
    .locals 0

    .line 26
    iget-object p1, p1, Lcom/mimikko/user/beans/models/SignRecordEntity;->key:Ljava/lang/Long;

    return-object p1
.end method

.method public bridge synthetic get(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 23
    check-cast p1, Lcom/mimikko/user/beans/models/SignRecordEntity;

    invoke-virtual {p0, p1}, Lcom/mimikko/user/beans/models/SignRecordEntity$2;->get(Lcom/mimikko/user/beans/models/SignRecordEntity;)Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public set(Lcom/mimikko/user/beans/models/SignRecordEntity;Ljava/lang/Long;)V
    .locals 0

    .line 31
    iput-object p2, p1, Lcom/mimikko/user/beans/models/SignRecordEntity;->key:Ljava/lang/Long;

    return-void
.end method

.method public bridge synthetic set(Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 0

    .line 23
    check-cast p1, Lcom/mimikko/user/beans/models/SignRecordEntity;

    check-cast p2, Ljava/lang/Long;

    invoke-virtual {p0, p1, p2}, Lcom/mimikko/user/beans/models/SignRecordEntity$2;->set(Lcom/mimikko/user/beans/models/SignRecordEntity;Ljava/lang/Long;)V

    return-void
.end method
