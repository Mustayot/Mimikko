.class public Lcom/mimikko/user/beans/CommodityItem;
.super Ljava/lang/Object;
.source "CommodityItem.java"


# instance fields
.field private buyDays:I
    .annotation runtime Ldef/zt;
        value = "BuyDays"
    .end annotation
.end field

.field private color:Ljava/lang/String;
    .annotation runtime Ldef/zt;
        value = "Color"
    .end annotation
.end field

.field private commodityBuyAuthorityList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    .annotation runtime Ldef/zt;
        value = "CommodityBuyAuthorityList"
    .end annotation
.end field

.field private commodityBuyRuleList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    .annotation runtime Ldef/zt;
        value = "CommodityBuyRuleList"
    .end annotation
.end field

.field private commodityDescription:Ljava/lang/String;
    .annotation runtime Ldef/zt;
        value = "CommodityDescription"
    .end annotation
.end field

.field private commodityDiscount:Ljava/lang/Object;
    .annotation runtime Ldef/zt;
        value = "CommodityDiscount"
    .end annotation
.end field

.field private commodityDiscountAuthorityList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    .annotation runtime Ldef/zt;
        value = "CommodityDiscountAuthorityList"
    .end annotation
.end field

.field private commodityDiscountRuleList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    .annotation runtime Ldef/zt;
        value = "CommodityDiscountRuleList"
    .end annotation
.end field

.field private commodityId:Ljava/lang/String;
    .annotation runtime Ldef/zt;
        value = "CommodityId"
    .end annotation
.end field

.field private commodityImg:Ljava/lang/String;
    .annotation runtime Ldef/zt;
        value = "CommodityImg"
    .end annotation
.end field

.field private commodityMoney:I
    .annotation runtime Ldef/zt;
        value = "CommodityMoney"
    .end annotation
.end field

.field private commodityName:Ljava/lang/String;
    .annotation runtime Ldef/zt;
        value = "CommodityName"
    .end annotation
.end field

.field private commodityNameId:Ljava/lang/String;
    .annotation runtime Ldef/zt;
        value = "CommodityNameId"
    .end annotation
.end field

.field private commodityPrice:I
    .annotation runtime Ldef/zt;
        value = "CommodityPrice"
    .end annotation
.end field

.field private commodityPutawayTime:Ljava/lang/String;
    .annotation runtime Ldef/zt;
        value = "CommodityPutawayTime"
    .end annotation
.end field

.field private commodityRepertory:I
    .annotation runtime Ldef/zt;
        value = "CommodityRepertory"
    .end annotation
.end field

.field private commodityType:Ljava/lang/Object;
    .annotation runtime Ldef/zt;
        value = "CommodityType"
    .end annotation
.end field

.field private commodityTypeId:Ljava/lang/String;
    .annotation runtime Ldef/zt;
        value = "CommodityTypeId"
    .end annotation
.end field

.field private commodityUnShelveTime:Ljava/lang/String;
    .annotation runtime Ldef/zt;
        value = "CommodityUnShelveTime"
    .end annotation
.end field

.field private creationTime:Ljava/lang/String;
    .annotation runtime Ldef/zt;
        value = "CreationTime"
    .end annotation
.end field

.field private index:I
    .annotation runtime Ldef/zt;
        value = "Index"
    .end annotation
.end field

.field private isBuy:Z
    .annotation runtime Ldef/zt;
        value = "IsBuy"
    .end annotation
.end field

.field private isDeleted:Z
    .annotation runtime Ldef/zt;
        value = "IsDeleted"
    .end annotation
.end field

.field private isDisplay:Z
    .annotation runtime Ldef/zt;
        value = "IsDisplay"
    .end annotation
.end field

.field private isDonate:Z
    .annotation runtime Ldef/zt;
        value = "IsDonate"
    .end annotation
.end field

.field private isSystemDonate:Z
    .annotation runtime Ldef/zt;
        value = "IsSystemDonate"
    .end annotation
.end field

.field private isUserOwn:Z
    .annotation runtime Ldef/zt;
        value = "IsUserOwn"
    .end annotation
.end field

.field private lastModifyTime:Ljava/lang/String;
    .annotation runtime Ldef/zt;
        value = "LastModifyTime"
    .end annotation
.end field

.field private parentId:Ljava/lang/Object;
    .annotation runtime Ldef/zt;
        value = "ParentId"
    .end annotation
.end field

.field private upperLimit:I
    .annotation runtime Ldef/zt;
        value = "UpperLimit"
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getBuyDays()I
    .locals 1

    .line 160
    iget v0, p0, Lcom/mimikko/user/beans/CommodityItem;->buyDays:I

    return v0
.end method

.method public getColor()Ljava/lang/String;
    .locals 1

    .line 240
    iget-object v0, p0, Lcom/mimikko/user/beans/CommodityItem;->color:Ljava/lang/String;

    return-object v0
.end method

.method public getCommodityBuyAuthorityList()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    .line 312
    iget-object v0, p0, Lcom/mimikko/user/beans/CommodityItem;->commodityBuyAuthorityList:Ljava/util/List;

    return-object v0
.end method

.method public getCommodityBuyRuleList()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    .line 288
    iget-object v0, p0, Lcom/mimikko/user/beans/CommodityItem;->commodityBuyRuleList:Ljava/util/List;

    return-object v0
.end method

.method public getCommodityDescription()Ljava/lang/String;
    .locals 1

    .line 200
    iget-object v0, p0, Lcom/mimikko/user/beans/CommodityItem;->commodityDescription:Ljava/lang/String;

    return-object v0
.end method

.method public getCommodityDiscount()Ljava/lang/Object;
    .locals 1

    .line 320
    iget-object v0, p0, Lcom/mimikko/user/beans/CommodityItem;->commodityDiscount:Ljava/lang/Object;

    return-object v0
.end method

.method public getCommodityDiscountAuthorityList()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    .line 256
    iget-object v0, p0, Lcom/mimikko/user/beans/CommodityItem;->commodityDiscountAuthorityList:Ljava/util/List;

    return-object v0
.end method

.method public getCommodityDiscountRuleList()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    .line 304
    iget-object v0, p0, Lcom/mimikko/user/beans/CommodityItem;->commodityDiscountRuleList:Ljava/util/List;

    return-object v0
.end method

.method public getCommodityId()Ljava/lang/String;
    .locals 1

    .line 224
    iget-object v0, p0, Lcom/mimikko/user/beans/CommodityItem;->commodityId:Ljava/lang/String;

    return-object v0
.end method

.method public getCommodityImg()Ljava/lang/String;
    .locals 1

    .line 184
    iget-object v0, p0, Lcom/mimikko/user/beans/CommodityItem;->commodityImg:Ljava/lang/String;

    return-object v0
.end method

.method public getCommodityMoney()I
    .locals 1

    .line 336
    iget v0, p0, Lcom/mimikko/user/beans/CommodityItem;->commodityMoney:I

    return v0
.end method

.method public getCommodityName()Ljava/lang/String;
    .locals 1

    .line 328
    iget-object v0, p0, Lcom/mimikko/user/beans/CommodityItem;->commodityName:Ljava/lang/String;

    return-object v0
.end method

.method public getCommodityNameId()Ljava/lang/String;
    .locals 1

    .line 176
    iget-object v0, p0, Lcom/mimikko/user/beans/CommodityItem;->commodityNameId:Ljava/lang/String;

    return-object v0
.end method

.method public getCommodityPrice()I
    .locals 1

    .line 120
    iget v0, p0, Lcom/mimikko/user/beans/CommodityItem;->commodityPrice:I

    return v0
.end method

.method public getCommodityPutawayTime()Ljava/lang/String;
    .locals 1

    .line 280
    iget-object v0, p0, Lcom/mimikko/user/beans/CommodityItem;->commodityPutawayTime:Ljava/lang/String;

    return-object v0
.end method

.method public getCommodityRepertory()I
    .locals 1

    .line 104
    iget v0, p0, Lcom/mimikko/user/beans/CommodityItem;->commodityRepertory:I

    return v0
.end method

.method public getCommodityType()Ljava/lang/Object;
    .locals 1

    .line 272
    iget-object v0, p0, Lcom/mimikko/user/beans/CommodityItem;->commodityType:Ljava/lang/Object;

    return-object v0
.end method

.method public getCommodityTypeId()Ljava/lang/String;
    .locals 1

    .line 168
    iget-object v0, p0, Lcom/mimikko/user/beans/CommodityItem;->commodityTypeId:Ljava/lang/String;

    return-object v0
.end method

.method public getCommodityUnShelveTime()Ljava/lang/String;
    .locals 1

    .line 264
    iget-object v0, p0, Lcom/mimikko/user/beans/CommodityItem;->commodityUnShelveTime:Ljava/lang/String;

    return-object v0
.end method

.method public getCreationTime()Ljava/lang/String;
    .locals 1

    .line 296
    iget-object v0, p0, Lcom/mimikko/user/beans/CommodityItem;->creationTime:Ljava/lang/String;

    return-object v0
.end method

.method public getIndex()I
    .locals 1

    .line 112
    iget v0, p0, Lcom/mimikko/user/beans/CommodityItem;->index:I

    return v0
.end method

.method public getLastModifyTime()Ljava/lang/String;
    .locals 1

    .line 128
    iget-object v0, p0, Lcom/mimikko/user/beans/CommodityItem;->lastModifyTime:Ljava/lang/String;

    return-object v0
.end method

.method public getParentId()Ljava/lang/Object;
    .locals 1

    .line 192
    iget-object v0, p0, Lcom/mimikko/user/beans/CommodityItem;->parentId:Ljava/lang/Object;

    return-object v0
.end method

.method public getUpperLimit()I
    .locals 1

    .line 136
    iget v0, p0, Lcom/mimikko/user/beans/CommodityItem;->upperLimit:I

    return v0
.end method

.method public isIsBuy()Z
    .locals 1

    .line 232
    iget-boolean v0, p0, Lcom/mimikko/user/beans/CommodityItem;->isBuy:Z

    return v0
.end method

.method public isIsDeleted()Z
    .locals 1

    .line 216
    iget-boolean v0, p0, Lcom/mimikko/user/beans/CommodityItem;->isDeleted:Z

    return v0
.end method

.method public isIsDisplay()Z
    .locals 1

    .line 152
    iget-boolean v0, p0, Lcom/mimikko/user/beans/CommodityItem;->isDisplay:Z

    return v0
.end method

.method public isIsDonate()Z
    .locals 1

    .line 208
    iget-boolean v0, p0, Lcom/mimikko/user/beans/CommodityItem;->isDonate:Z

    return v0
.end method

.method public isIsSystemDonate()Z
    .locals 1

    .line 248
    iget-boolean v0, p0, Lcom/mimikko/user/beans/CommodityItem;->isSystemDonate:Z

    return v0
.end method

.method public isIsUserOwn()Z
    .locals 1

    .line 144
    iget-boolean v0, p0, Lcom/mimikko/user/beans/CommodityItem;->isUserOwn:Z

    return v0
.end method

.method public setBuyDays(I)V
    .locals 0

    .line 156
    iput p1, p0, Lcom/mimikko/user/beans/CommodityItem;->buyDays:I

    return-void
.end method

.method public setColor(Ljava/lang/String;)V
    .locals 0

    .line 236
    iput-object p1, p0, Lcom/mimikko/user/beans/CommodityItem;->color:Ljava/lang/String;

    return-void
.end method

.method public setCommodityBuyAuthorityList(Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;)V"
        }
    .end annotation

    .line 308
    iput-object p1, p0, Lcom/mimikko/user/beans/CommodityItem;->commodityBuyAuthorityList:Ljava/util/List;

    return-void
.end method

.method public setCommodityBuyRuleList(Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;)V"
        }
    .end annotation

    .line 284
    iput-object p1, p0, Lcom/mimikko/user/beans/CommodityItem;->commodityBuyRuleList:Ljava/util/List;

    return-void
.end method

.method public setCommodityDescription(Ljava/lang/String;)V
    .locals 0

    .line 196
    iput-object p1, p0, Lcom/mimikko/user/beans/CommodityItem;->commodityDescription:Ljava/lang/String;

    return-void
.end method

.method public setCommodityDiscount(Ljava/lang/Object;)V
    .locals 0

    .line 316
    iput-object p1, p0, Lcom/mimikko/user/beans/CommodityItem;->commodityDiscount:Ljava/lang/Object;

    return-void
.end method

.method public setCommodityDiscountAuthorityList(Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;)V"
        }
    .end annotation

    .line 252
    iput-object p1, p0, Lcom/mimikko/user/beans/CommodityItem;->commodityDiscountAuthorityList:Ljava/util/List;

    return-void
.end method

.method public setCommodityDiscountRuleList(Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;)V"
        }
    .end annotation

    .line 300
    iput-object p1, p0, Lcom/mimikko/user/beans/CommodityItem;->commodityDiscountRuleList:Ljava/util/List;

    return-void
.end method

.method public setCommodityId(Ljava/lang/String;)V
    .locals 0

    .line 220
    iput-object p1, p0, Lcom/mimikko/user/beans/CommodityItem;->commodityId:Ljava/lang/String;

    return-void
.end method

.method public setCommodityImg(Ljava/lang/String;)V
    .locals 0

    .line 180
    iput-object p1, p0, Lcom/mimikko/user/beans/CommodityItem;->commodityImg:Ljava/lang/String;

    return-void
.end method

.method public setCommodityMoney(I)V
    .locals 0

    .line 332
    iput p1, p0, Lcom/mimikko/user/beans/CommodityItem;->commodityMoney:I

    return-void
.end method

.method public setCommodityName(Ljava/lang/String;)V
    .locals 0

    .line 324
    iput-object p1, p0, Lcom/mimikko/user/beans/CommodityItem;->commodityName:Ljava/lang/String;

    return-void
.end method

.method public setCommodityNameId(Ljava/lang/String;)V
    .locals 0

    .line 172
    iput-object p1, p0, Lcom/mimikko/user/beans/CommodityItem;->commodityNameId:Ljava/lang/String;

    return-void
.end method

.method public setCommodityPrice(I)V
    .locals 0

    .line 116
    iput p1, p0, Lcom/mimikko/user/beans/CommodityItem;->commodityPrice:I

    return-void
.end method

.method public setCommodityPutawayTime(Ljava/lang/String;)V
    .locals 0

    .line 276
    iput-object p1, p0, Lcom/mimikko/user/beans/CommodityItem;->commodityPutawayTime:Ljava/lang/String;

    return-void
.end method

.method public setCommodityRepertory(I)V
    .locals 0

    .line 100
    iput p1, p0, Lcom/mimikko/user/beans/CommodityItem;->commodityRepertory:I

    return-void
.end method

.method public setCommodityType(Ljava/lang/Object;)V
    .locals 0

    .line 268
    iput-object p1, p0, Lcom/mimikko/user/beans/CommodityItem;->commodityType:Ljava/lang/Object;

    return-void
.end method

.method public setCommodityTypeId(Ljava/lang/String;)V
    .locals 0

    .line 164
    iput-object p1, p0, Lcom/mimikko/user/beans/CommodityItem;->commodityTypeId:Ljava/lang/String;

    return-void
.end method

.method public setCommodityUnShelveTime(Ljava/lang/String;)V
    .locals 0

    .line 260
    iput-object p1, p0, Lcom/mimikko/user/beans/CommodityItem;->commodityUnShelveTime:Ljava/lang/String;

    return-void
.end method

.method public setCreationTime(Ljava/lang/String;)V
    .locals 0

    .line 292
    iput-object p1, p0, Lcom/mimikko/user/beans/CommodityItem;->creationTime:Ljava/lang/String;

    return-void
.end method

.method public setIndex(I)V
    .locals 0

    .line 108
    iput p1, p0, Lcom/mimikko/user/beans/CommodityItem;->index:I

    return-void
.end method

.method public setIsBuy(Z)V
    .locals 0

    .line 228
    iput-boolean p1, p0, Lcom/mimikko/user/beans/CommodityItem;->isBuy:Z

    return-void
.end method

.method public setIsDeleted(Z)V
    .locals 0

    .line 212
    iput-boolean p1, p0, Lcom/mimikko/user/beans/CommodityItem;->isDeleted:Z

    return-void
.end method

.method public setIsDisplay(Z)V
    .locals 0

    .line 148
    iput-boolean p1, p0, Lcom/mimikko/user/beans/CommodityItem;->isDisplay:Z

    return-void
.end method

.method public setIsDonate(Z)V
    .locals 0

    .line 204
    iput-boolean p1, p0, Lcom/mimikko/user/beans/CommodityItem;->isDonate:Z

    return-void
.end method

.method public setIsSystemDonate(Z)V
    .locals 0

    .line 244
    iput-boolean p1, p0, Lcom/mimikko/user/beans/CommodityItem;->isSystemDonate:Z

    return-void
.end method

.method public setIsUserOwn(Z)V
    .locals 0

    .line 140
    iput-boolean p1, p0, Lcom/mimikko/user/beans/CommodityItem;->isUserOwn:Z

    return-void
.end method

.method public setLastModifyTime(Ljava/lang/String;)V
    .locals 0

    .line 124
    iput-object p1, p0, Lcom/mimikko/user/beans/CommodityItem;->lastModifyTime:Ljava/lang/String;

    return-void
.end method

.method public setParentId(Ljava/lang/Object;)V
    .locals 0

    .line 188
    iput-object p1, p0, Lcom/mimikko/user/beans/CommodityItem;->parentId:Ljava/lang/Object;

    return-void
.end method

.method public setUpperLimit(I)V
    .locals 0

    .line 132
    iput p1, p0, Lcom/mimikko/user/beans/CommodityItem;->upperLimit:I

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    .line 341
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "CommodityItem{commodityRepertory = \'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/mimikko/user/beans/CommodityItem;->commodityRepertory:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const/16 v1, 0x27

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v2, ",index = \'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/mimikko/user/beans/CommodityItem;->index:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v2, ",commodityPrice = \'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/mimikko/user/beans/CommodityItem;->commodityPrice:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v2, ",lastModifyTime = \'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/mimikko/user/beans/CommodityItem;->lastModifyTime:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v2, ",upperLimit = \'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/mimikko/user/beans/CommodityItem;->upperLimit:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v2, ",isUserOwn = \'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v2, p0, Lcom/mimikko/user/beans/CommodityItem;->isUserOwn:Z

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v2, ",isDisplay = \'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v2, p0, Lcom/mimikko/user/beans/CommodityItem;->isDisplay:Z

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v2, ",buyDays = \'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/mimikko/user/beans/CommodityItem;->buyDays:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v2, ",commodityTypeId = \'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/mimikko/user/beans/CommodityItem;->commodityTypeId:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v2, ",commodityNameId = \'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/mimikko/user/beans/CommodityItem;->commodityNameId:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v2, ",commodityImg = \'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/mimikko/user/beans/CommodityItem;->commodityImg:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v2, ",parentId = \'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/mimikko/user/beans/CommodityItem;->parentId:Ljava/lang/Object;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v2, ",commodityDescription = \'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/mimikko/user/beans/CommodityItem;->commodityDescription:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v2, ",isDonate = \'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v2, p0, Lcom/mimikko/user/beans/CommodityItem;->isDonate:Z

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v2, ",isDeleted = \'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v2, p0, Lcom/mimikko/user/beans/CommodityItem;->isDeleted:Z

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v2, ",commodityId = \'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/mimikko/user/beans/CommodityItem;->commodityId:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v2, ",isBuy = \'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v2, p0, Lcom/mimikko/user/beans/CommodityItem;->isBuy:Z

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v2, ",color = \'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/mimikko/user/beans/CommodityItem;->color:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v2, ",isSystemDonate = \'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v2, p0, Lcom/mimikko/user/beans/CommodityItem;->isSystemDonate:Z

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v2, ",commodityDiscountAuthorityList = \'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/mimikko/user/beans/CommodityItem;->commodityDiscountAuthorityList:Ljava/util/List;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v2, ",commodityUnShelveTime = \'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/mimikko/user/beans/CommodityItem;->commodityUnShelveTime:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v2, ",commodityType = \'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/mimikko/user/beans/CommodityItem;->commodityType:Ljava/lang/Object;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v2, ",commodityPutawayTime = \'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/mimikko/user/beans/CommodityItem;->commodityPutawayTime:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v2, ",commodityBuyRuleList = \'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/mimikko/user/beans/CommodityItem;->commodityBuyRuleList:Ljava/util/List;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v2, ",creationTime = \'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/mimikko/user/beans/CommodityItem;->creationTime:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v2, ",commodityDiscountRuleList = \'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/mimikko/user/beans/CommodityItem;->commodityDiscountRuleList:Ljava/util/List;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v2, ",commodityBuyAuthorityList = \'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/mimikko/user/beans/CommodityItem;->commodityBuyAuthorityList:Ljava/util/List;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v2, ",commodityDiscount = \'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/mimikko/user/beans/CommodityItem;->commodityDiscount:Ljava/lang/Object;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v2, ",commodityName = \'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/mimikko/user/beans/CommodityItem;->commodityName:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v2, ",commodityMoney = \'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/mimikko/user/beans/CommodityItem;->commodityMoney:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v1, "}"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
