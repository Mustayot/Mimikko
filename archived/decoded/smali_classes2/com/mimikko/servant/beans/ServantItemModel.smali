.class public Lcom/mimikko/servant/beans/ServantItemModel;
.super Ljava/lang/Object;
.source "ServantItemModel.java"


# instance fields
.field private favorability:I
    .annotation runtime Ldef/zt;
        value = "Favorability"
    .end annotation
.end field

.field private imageUrl:Ljava/lang/String;
    .annotation runtime Ldef/zt;
        value = "ServantImageUrl"
    .end annotation
.end field

.field private isDefault:Ljava/lang/Boolean;
    .annotation runtime Ldef/zt;
        value = "IsDefault"
    .end annotation
.end field

.field private level:I
    .annotation runtime Ldef/zt;
        value = "Level"
    .end annotation
.end field

.field private maxFavorability:I
    .annotation runtime Ldef/zt;
        value = "MaxFavorability"
    .end annotation
.end field

.field private name:Ljava/lang/String;
    .annotation runtime Ldef/zt;
        value = "ServantName"
    .end annotation
.end field

.field private resource:Ljava/lang/String;
    .annotation runtime Ldef/zt;
        value = "ServantResource"
    .end annotation
.end field

.field private servantId:Ljava/lang/String;
    .annotation runtime Ldef/zt;
        value = "ServantId"
    .end annotation
.end field

.field private status:I


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 6
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getDefault()Ljava/lang/Boolean;
    .locals 1

    .line 36
    iget-object v0, p0, Lcom/mimikko/servant/beans/ServantItemModel;->isDefault:Ljava/lang/Boolean;

    return-object v0
.end method

.method public getFavorability()I
    .locals 1

    .line 28
    iget v0, p0, Lcom/mimikko/servant/beans/ServantItemModel;->favorability:I

    return v0
.end method

.method public getImageUrl()Ljava/lang/String;
    .locals 1

    .line 68
    iget-object v0, p0, Lcom/mimikko/servant/beans/ServantItemModel;->imageUrl:Ljava/lang/String;

    return-object v0
.end method

.method public getLevel()I
    .locals 1

    .line 44
    iget v0, p0, Lcom/mimikko/servant/beans/ServantItemModel;->level:I

    return v0
.end method

.method public getMaxFavorability()I
    .locals 1

    .line 52
    iget v0, p0, Lcom/mimikko/servant/beans/ServantItemModel;->maxFavorability:I

    return v0
.end method

.method public getName()Ljava/lang/String;
    .locals 1

    .line 76
    iget-object v0, p0, Lcom/mimikko/servant/beans/ServantItemModel;->name:Ljava/lang/String;

    return-object v0
.end method

.method public getResource()Ljava/lang/String;
    .locals 1

    .line 84
    iget-object v0, p0, Lcom/mimikko/servant/beans/ServantItemModel;->resource:Ljava/lang/String;

    return-object v0
.end method

.method public getServantId()Ljava/lang/String;
    .locals 1

    .line 60
    iget-object v0, p0, Lcom/mimikko/servant/beans/ServantItemModel;->servantId:Ljava/lang/String;

    return-object v0
.end method

.method public getStatus()I
    .locals 1

    .line 92
    iget v0, p0, Lcom/mimikko/servant/beans/ServantItemModel;->status:I

    return v0
.end method

.method public setDefault(Ljava/lang/Boolean;)V
    .locals 0

    .line 40
    iput-object p1, p0, Lcom/mimikko/servant/beans/ServantItemModel;->isDefault:Ljava/lang/Boolean;

    return-void
.end method

.method public setFavorability(I)V
    .locals 0

    .line 32
    iput p1, p0, Lcom/mimikko/servant/beans/ServantItemModel;->favorability:I

    return-void
.end method

.method public setImageUrl(Ljava/lang/String;)V
    .locals 0

    .line 72
    iput-object p1, p0, Lcom/mimikko/servant/beans/ServantItemModel;->imageUrl:Ljava/lang/String;

    return-void
.end method

.method public setLevel(I)V
    .locals 0

    .line 48
    iput p1, p0, Lcom/mimikko/servant/beans/ServantItemModel;->level:I

    return-void
.end method

.method public setMaxFavorability(I)V
    .locals 0

    .line 56
    iput p1, p0, Lcom/mimikko/servant/beans/ServantItemModel;->maxFavorability:I

    return-void
.end method

.method public setName(Ljava/lang/String;)V
    .locals 0

    .line 80
    iput-object p1, p0, Lcom/mimikko/servant/beans/ServantItemModel;->name:Ljava/lang/String;

    return-void
.end method

.method public setResource(Ljava/lang/String;)V
    .locals 0

    .line 88
    iput-object p1, p0, Lcom/mimikko/servant/beans/ServantItemModel;->resource:Ljava/lang/String;

    return-void
.end method

.method public setServantId(Ljava/lang/String;)V
    .locals 0

    .line 64
    iput-object p1, p0, Lcom/mimikko/servant/beans/ServantItemModel;->servantId:Ljava/lang/String;

    return-void
.end method

.method public setStatus(I)V
    .locals 0

    .line 96
    iput p1, p0, Lcom/mimikko/servant/beans/ServantItemModel;->status:I

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    .line 101
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "ServantItemModel{favorability="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/mimikko/servant/beans/ServantItemModel;->favorability:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", isDefault="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/mimikko/servant/beans/ServantItemModel;->isDefault:Ljava/lang/Boolean;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", level="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/mimikko/servant/beans/ServantItemModel;->level:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", maxFavorability="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/mimikko/servant/beans/ServantItemModel;->maxFavorability:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", servantId=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/mimikko/servant/beans/ServantItemModel;->servantId:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v1, 0x27

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v2, ", imageUrl=\'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/mimikko/servant/beans/ServantItemModel;->imageUrl:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v2, ", name=\'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/mimikko/servant/beans/ServantItemModel;->name:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v2, ", resource=\'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/mimikko/servant/beans/ServantItemModel;->resource:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v1, ", status="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/mimikko/servant/beans/ServantItemModel;->status:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const/16 v1, 0x7d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
