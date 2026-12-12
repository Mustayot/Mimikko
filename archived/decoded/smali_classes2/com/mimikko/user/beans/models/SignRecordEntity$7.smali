.class final Lcom/mimikko/user/beans/models/SignRecordEntity$7;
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
        "Lio/requery/proxy/PropertyState;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 152
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public get(Lcom/mimikko/user/beans/models/SignRecordEntity;)Lio/requery/proxy/PropertyState;
    .locals 0

    .line 155
    invoke-static {p1}, Lcom/mimikko/user/beans/models/SignRecordEntity;->access$300(Lcom/mimikko/user/beans/models/SignRecordEntity;)Lio/requery/proxy/PropertyState;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic get(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 152
    check-cast p1, Lcom/mimikko/user/beans/models/SignRecordEntity;

    invoke-virtual {p0, p1}, Lcom/mimikko/user/beans/models/SignRecordEntity$7;->get(Lcom/mimikko/user/beans/models/SignRecordEntity;)Lio/requery/proxy/PropertyState;

    move-result-object p1

    return-object p1
.end method

.method public set(Lcom/mimikko/user/beans/models/SignRecordEntity;Lio/requery/proxy/PropertyState;)V
    .locals 0

    .line 160
    invoke-static {p1, p2}, Lcom/mimikko/user/beans/models/SignRecordEntity;->access$302(Lcom/mimikko/user/beans/models/SignRecordEntity;Lio/requery/proxy/PropertyState;)Lio/requery/proxy/PropertyState;

    return-void
.end method

.method public bridge synthetic set(Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 0

    .line 152
    check-cast p1, Lcom/mimikko/user/beans/models/SignRecordEntity;

    check-cast p2, Lio/requery/proxy/PropertyState;

    invoke-virtual {p0, p1, p2}, Lcom/mimikko/user/beans/models/SignRecordEntity$7;->set(Lcom/mimikko/user/beans/models/SignRecordEntity;Lio/requery/proxy/PropertyState;)V

    return-void
.end method
