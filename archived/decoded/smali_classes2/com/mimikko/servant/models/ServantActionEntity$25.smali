.class final Lcom/mimikko/servant/models/ServantActionEntity$25;
.super Ljava/lang/Object;
.source "ServantActionEntity.java"

# interfaces
.implements Ldef/bts;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mimikko/servant/models/ServantActionEntity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ldef/bts<",
        "Lcom/mimikko/servant/models/ServantActionEntity;",
        "Lio/requery/proxy/i<",
        "Lcom/mimikko/servant/models/ServantActionEntity;",
        ">;>;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 469
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public apply(Lcom/mimikko/servant/models/ServantActionEntity;)Lio/requery/proxy/i;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/mimikko/servant/models/ServantActionEntity;",
            ")",
            "Lio/requery/proxy/i<",
            "Lcom/mimikko/servant/models/ServantActionEntity;",
            ">;"
        }
    .end annotation

    .line 472
    invoke-static {p1}, Lcom/mimikko/servant/models/ServantActionEntity;->access$1200(Lcom/mimikko/servant/models/ServantActionEntity;)Lio/requery/proxy/i;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic apply(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 469
    check-cast p1, Lcom/mimikko/servant/models/ServantActionEntity;

    invoke-virtual {p0, p1}, Lcom/mimikko/servant/models/ServantActionEntity$25;->apply(Lcom/mimikko/servant/models/ServantActionEntity;)Lio/requery/proxy/i;

    move-result-object p1

    return-object p1
.end method
