.class final Lcom/mimikko/servant/models/ServantEntity$12;
.super Ljava/lang/Object;
.source "ServantEntity.java"

# interfaces
.implements Lio/requery/proxy/p;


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
        "Lio/requery/proxy/p<",
        "Lcom/mimikko/servant/models/ServantEntity;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 191
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public get(Lcom/mimikko/servant/models/ServantEntity;)Ljava/lang/Integer;
    .locals 0

    .line 194
    invoke-static {p1}, Lcom/mimikko/servant/models/ServantEntity;->access$1100(Lcom/mimikko/servant/models/ServantEntity;)I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic get(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 191
    check-cast p1, Lcom/mimikko/servant/models/ServantEntity;

    invoke-virtual {p0, p1}, Lcom/mimikko/servant/models/ServantEntity$12;->get(Lcom/mimikko/servant/models/ServantEntity;)Ljava/lang/Integer;

    move-result-object p1

    return-object p1
.end method

.method public getInt(Lcom/mimikko/servant/models/ServantEntity;)I
    .locals 0

    .line 204
    invoke-static {p1}, Lcom/mimikko/servant/models/ServantEntity;->access$1100(Lcom/mimikko/servant/models/ServantEntity;)I

    move-result p1

    return p1
.end method

.method public bridge synthetic getInt(Ljava/lang/Object;)I
    .locals 0

    .line 191
    check-cast p1, Lcom/mimikko/servant/models/ServantEntity;

    invoke-virtual {p0, p1}, Lcom/mimikko/servant/models/ServantEntity$12;->getInt(Lcom/mimikko/servant/models/ServantEntity;)I

    move-result p1

    return p1
.end method

.method public set(Lcom/mimikko/servant/models/ServantEntity;Ljava/lang/Integer;)V
    .locals 0

    .line 199
    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p2

    invoke-static {p1, p2}, Lcom/mimikko/servant/models/ServantEntity;->access$1102(Lcom/mimikko/servant/models/ServantEntity;I)I

    return-void
.end method

.method public bridge synthetic set(Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 0

    .line 191
    check-cast p1, Lcom/mimikko/servant/models/ServantEntity;

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p0, p1, p2}, Lcom/mimikko/servant/models/ServantEntity$12;->set(Lcom/mimikko/servant/models/ServantEntity;Ljava/lang/Integer;)V

    return-void
.end method

.method public setInt(Lcom/mimikko/servant/models/ServantEntity;I)V
    .locals 0

    .line 209
    invoke-static {p1, p2}, Lcom/mimikko/servant/models/ServantEntity;->access$1102(Lcom/mimikko/servant/models/ServantEntity;I)I

    return-void
.end method

.method public bridge synthetic setInt(Ljava/lang/Object;I)V
    .locals 0

    .line 191
    check-cast p1, Lcom/mimikko/servant/models/ServantEntity;

    invoke-virtual {p0, p1, p2}, Lcom/mimikko/servant/models/ServantEntity$12;->setInt(Lcom/mimikko/servant/models/ServantEntity;I)V

    return-void
.end method
