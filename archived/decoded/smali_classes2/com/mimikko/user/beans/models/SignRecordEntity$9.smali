.class final Lcom/mimikko/user/beans/models/SignRecordEntity$9;
.super Ljava/lang/Object;
.source "SignRecordEntity.java"

# interfaces
.implements Ldef/bts;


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
        "Ldef/bts<",
        "Lcom/mimikko/user/beans/models/SignRecordEntity;",
        "Lio/requery/proxy/i<",
        "Lcom/mimikko/user/beans/models/SignRecordEntity;",
        ">;>;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 183
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public apply(Lcom/mimikko/user/beans/models/SignRecordEntity;)Lio/requery/proxy/i;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/mimikko/user/beans/models/SignRecordEntity;",
            ")",
            "Lio/requery/proxy/i<",
            "Lcom/mimikko/user/beans/models/SignRecordEntity;",
            ">;"
        }
    .end annotation

    .line 186
    invoke-static {p1}, Lcom/mimikko/user/beans/models/SignRecordEntity;->access$400(Lcom/mimikko/user/beans/models/SignRecordEntity;)Lio/requery/proxy/i;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic apply(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 183
    check-cast p1, Lcom/mimikko/user/beans/models/SignRecordEntity;

    invoke-virtual {p0, p1}, Lcom/mimikko/user/beans/models/SignRecordEntity$9;->apply(Lcom/mimikko/user/beans/models/SignRecordEntity;)Lio/requery/proxy/i;

    move-result-object p1

    return-object p1
.end method
