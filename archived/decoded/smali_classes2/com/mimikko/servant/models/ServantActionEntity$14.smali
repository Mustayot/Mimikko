.class final Lcom/mimikko/servant/models/ServantActionEntity$14;
.super Ljava/lang/Object;
.source "ServantActionEntity.java"

# interfaces
.implements Lio/requery/proxy/p;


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
        "Lio/requery/proxy/p<",
        "Lcom/mimikko/servant/models/ServantActionEntity;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 229
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public get(Lcom/mimikko/servant/models/ServantActionEntity;)Ljava/lang/Integer;
    .locals 0

    .line 232
    iget p1, p1, Lcom/mimikko/servant/models/ServantActionEntity;->fadeInMsec:I

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic get(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 229
    check-cast p1, Lcom/mimikko/servant/models/ServantActionEntity;

    invoke-virtual {p0, p1}, Lcom/mimikko/servant/models/ServantActionEntity$14;->get(Lcom/mimikko/servant/models/ServantActionEntity;)Ljava/lang/Integer;

    move-result-object p1

    return-object p1
.end method

.method public getInt(Lcom/mimikko/servant/models/ServantActionEntity;)I
    .locals 0

    .line 244
    iget p1, p1, Lcom/mimikko/servant/models/ServantActionEntity;->fadeInMsec:I

    return p1
.end method

.method public bridge synthetic getInt(Ljava/lang/Object;)I
    .locals 0

    .line 229
    check-cast p1, Lcom/mimikko/servant/models/ServantActionEntity;

    invoke-virtual {p0, p1}, Lcom/mimikko/servant/models/ServantActionEntity$14;->getInt(Lcom/mimikko/servant/models/ServantActionEntity;)I

    move-result p1

    return p1
.end method

.method public set(Lcom/mimikko/servant/models/ServantActionEntity;Ljava/lang/Integer;)V
    .locals 0

    if-eqz p2, :cond_0

    .line 238
    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p2

    iput p2, p1, Lcom/mimikko/servant/models/ServantActionEntity;->fadeInMsec:I

    :cond_0
    return-void
.end method

.method public bridge synthetic set(Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 0

    .line 229
    check-cast p1, Lcom/mimikko/servant/models/ServantActionEntity;

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p0, p1, p2}, Lcom/mimikko/servant/models/ServantActionEntity$14;->set(Lcom/mimikko/servant/models/ServantActionEntity;Ljava/lang/Integer;)V

    return-void
.end method

.method public setInt(Lcom/mimikko/servant/models/ServantActionEntity;I)V
    .locals 0

    .line 249
    iput p2, p1, Lcom/mimikko/servant/models/ServantActionEntity;->fadeInMsec:I

    return-void
.end method

.method public bridge synthetic setInt(Ljava/lang/Object;I)V
    .locals 0

    .line 229
    check-cast p1, Lcom/mimikko/servant/models/ServantActionEntity;

    invoke-virtual {p0, p1, p2}, Lcom/mimikko/servant/models/ServantActionEntity$14;->setInt(Lcom/mimikko/servant/models/ServantActionEntity;I)V

    return-void
.end method
