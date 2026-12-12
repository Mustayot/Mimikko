.class final Lcom/mimikko/servant/models/ServantEntity$14;
.super Ljava/lang/Object;
.source "ServantEntity.java"

# interfaces
.implements Lio/requery/proxy/y;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mimikko/servant/models/ServantEntity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lio/requery/proxy/y<",
        "Lcom/mimikko/servant/models/ServantEntity;",
        "Ljava/lang/String;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 233
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic get(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 233
    check-cast p1, Lcom/mimikko/servant/models/ServantEntity;

    invoke-virtual {p0, p1}, Lcom/mimikko/servant/models/ServantEntity$14;->get(Lcom/mimikko/servant/models/ServantEntity;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public get(Lcom/mimikko/servant/models/ServantEntity;)Ljava/lang/String;
    .locals 0

    .line 236
    invoke-static {p1}, Lcom/mimikko/servant/models/ServantEntity;->access$1300(Lcom/mimikko/servant/models/ServantEntity;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public set(Lcom/mimikko/servant/models/ServantEntity;Ljava/lang/String;)V
    .locals 0

    .line 241
    invoke-static {p1, p2}, Lcom/mimikko/servant/models/ServantEntity;->access$1302(Lcom/mimikko/servant/models/ServantEntity;Ljava/lang/String;)Ljava/lang/String;

    return-void
.end method

.method public bridge synthetic set(Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 0

    .line 233
    check-cast p1, Lcom/mimikko/servant/models/ServantEntity;

    check-cast p2, Ljava/lang/String;

    invoke-virtual {p0, p1, p2}, Lcom/mimikko/servant/models/ServantEntity$14;->set(Lcom/mimikko/servant/models/ServantEntity;Ljava/lang/String;)V

    return-void
.end method
