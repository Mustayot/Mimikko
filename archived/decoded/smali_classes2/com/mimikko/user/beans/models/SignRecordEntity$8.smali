.class final Lcom/mimikko/user/beans/models/SignRecordEntity$8;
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
        "Ljava/lang/String;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 140
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic get(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 140
    check-cast p1, Lcom/mimikko/user/beans/models/SignRecordEntity;

    invoke-virtual {p0, p1}, Lcom/mimikko/user/beans/models/SignRecordEntity$8;->get(Lcom/mimikko/user/beans/models/SignRecordEntity;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public get(Lcom/mimikko/user/beans/models/SignRecordEntity;)Ljava/lang/String;
    .locals 0

    .line 143
    iget-object p1, p1, Lcom/mimikko/user/beans/models/SignRecordEntity;->userId:Ljava/lang/String;

    return-object p1
.end method

.method public set(Lcom/mimikko/user/beans/models/SignRecordEntity;Ljava/lang/String;)V
    .locals 0

    .line 148
    iput-object p2, p1, Lcom/mimikko/user/beans/models/SignRecordEntity;->userId:Ljava/lang/String;

    return-void
.end method

.method public bridge synthetic set(Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 0

    .line 140
    check-cast p1, Lcom/mimikko/user/beans/models/SignRecordEntity;

    check-cast p2, Ljava/lang/String;

    invoke-virtual {p0, p1, p2}, Lcom/mimikko/user/beans/models/SignRecordEntity$8;->set(Lcom/mimikko/user/beans/models/SignRecordEntity;Ljava/lang/String;)V

    return-void
.end method
