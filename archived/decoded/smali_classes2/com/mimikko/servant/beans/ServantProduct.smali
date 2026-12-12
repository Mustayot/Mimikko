.class public Lcom/mimikko/servant/beans/ServantProduct;
.super Ljava/lang/Object;
.source "ServantProduct.java"


# instance fields
.field private dataJson:Ljava/lang/String;
    .annotation runtime Ldef/zt;
        value = "DataJson"
    .end annotation
.end field

.field private id:Ljava/lang/String;
    .annotation runtime Ldef/zt;
        value = "ServantProductId"
    .end annotation
.end field

.field private name:Ljava/lang/String;
    .annotation runtime Ldef/zt;
        value = "ServantProductName"
    .end annotation
.end field

.field private resource:Ljava/lang/String;
    .annotation runtime Ldef/zt;
        value = "Resource"
    .end annotation
.end field

.field private servantId:Ljava/lang/String;
    .annotation runtime Ldef/zt;
        value = "ServantIdList"
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getDataJson()Ljava/lang/String;
    .locals 1

    .line 55
    iget-object v0, p0, Lcom/mimikko/servant/beans/ServantProduct;->dataJson:Ljava/lang/String;

    return-object v0
.end method

.method public getId()Ljava/lang/String;
    .locals 1

    .line 23
    iget-object v0, p0, Lcom/mimikko/servant/beans/ServantProduct;->id:Ljava/lang/String;

    return-object v0
.end method

.method public getName()Ljava/lang/String;
    .locals 1

    .line 31
    iget-object v0, p0, Lcom/mimikko/servant/beans/ServantProduct;->name:Ljava/lang/String;

    return-object v0
.end method

.method public getResource()Ljava/lang/String;
    .locals 1

    .line 47
    iget-object v0, p0, Lcom/mimikko/servant/beans/ServantProduct;->resource:Ljava/lang/String;

    return-object v0
.end method

.method public getServantId()Ljava/lang/String;
    .locals 1

    .line 39
    iget-object v0, p0, Lcom/mimikko/servant/beans/ServantProduct;->servantId:Ljava/lang/String;

    return-object v0
.end method

.method public setDataJson(Ljava/lang/String;)V
    .locals 0

    .line 59
    iput-object p1, p0, Lcom/mimikko/servant/beans/ServantProduct;->dataJson:Ljava/lang/String;

    return-void
.end method

.method public setId(Ljava/lang/String;)V
    .locals 0

    .line 27
    iput-object p1, p0, Lcom/mimikko/servant/beans/ServantProduct;->id:Ljava/lang/String;

    return-void
.end method

.method public setName(Ljava/lang/String;)V
    .locals 0

    .line 35
    iput-object p1, p0, Lcom/mimikko/servant/beans/ServantProduct;->name:Ljava/lang/String;

    return-void
.end method

.method public setResource(Ljava/lang/String;)V
    .locals 0

    .line 51
    iput-object p1, p0, Lcom/mimikko/servant/beans/ServantProduct;->resource:Ljava/lang/String;

    return-void
.end method

.method public setServantId(Ljava/lang/String;)V
    .locals 0

    .line 43
    iput-object p1, p0, Lcom/mimikko/servant/beans/ServantProduct;->servantId:Ljava/lang/String;

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    .line 64
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "ServantProduct{id=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/mimikko/servant/beans/ServantProduct;->id:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v1, 0x27

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v2, ", name=\'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/mimikko/servant/beans/ServantProduct;->name:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v2, ", servantId=\'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/mimikko/servant/beans/ServantProduct;->servantId:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v2, ", resource=\'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/mimikko/servant/beans/ServantProduct;->resource:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v2, ", dataJson=\'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/mimikko/servant/beans/ServantProduct;->dataJson:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const/16 v1, 0x7d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
