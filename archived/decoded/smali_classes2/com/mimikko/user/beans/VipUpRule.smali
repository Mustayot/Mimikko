.class public Lcom/mimikko/user/beans/VipUpRule;
.super Ljava/lang/Object;
.source "VipUpRule.java"


# instance fields
.field private commodityBuyRuleAnd:Z
    .annotation runtime Ldef/zt;
        value = "CommodityBuyRuleAnd"
    .end annotation
.end field

.field private commodityBuyRuleNot:Z
    .annotation runtime Ldef/zt;
        value = "CommodityBuyRuleNot"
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

.field private lastModifyTime:Ljava/lang/String;
    .annotation runtime Ldef/zt;
        value = "LastModifyTime"
    .end annotation
.end field

.field private memberName:Ljava/lang/String;
    .annotation runtime Ldef/zt;
        value = "MemberName"
    .end annotation
.end field

.field private operator:Ljava/lang/String;
    .annotation runtime Ldef/zt;
        value = "Operator"
    .end annotation
.end field

.field private remark:Ljava/lang/String;
    .annotation runtime Ldef/zt;
        value = "Remark"
    .end annotation
.end field

.field private ruleId:Ljava/lang/String;
    .annotation runtime Ldef/zt;
        value = "RuleId"
    .end annotation
.end field

.field private targetName:Ljava/lang/String;
    .annotation runtime Ldef/zt;
        value = "TargetName"
    .end annotation
.end field

.field private targetValue:Ljava/lang/String;
    .annotation runtime Ldef/zt;
        value = "TargetValue"
    .end annotation
.end field

.field private vipId:Ljava/lang/String;
    .annotation runtime Ldef/zt;
        value = "VipId"
    .end annotation
.end field

.field private vipUpRuleId:Ljava/lang/String;
    .annotation runtime Ldef/zt;
        value = "VipUpRuleId"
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
.method public getCreationTime()Ljava/lang/String;
    .locals 1

    .line 131
    iget-object v0, p0, Lcom/mimikko/user/beans/VipUpRule;->creationTime:Ljava/lang/String;

    return-object v0
.end method

.method public getIndex()I
    .locals 1

    .line 75
    iget v0, p0, Lcom/mimikko/user/beans/VipUpRule;->index:I

    return v0
.end method

.method public getLastModifyTime()Ljava/lang/String;
    .locals 1

    .line 91
    iget-object v0, p0, Lcom/mimikko/user/beans/VipUpRule;->lastModifyTime:Ljava/lang/String;

    return-object v0
.end method

.method public getMemberName()Ljava/lang/String;
    .locals 1

    .line 139
    iget-object v0, p0, Lcom/mimikko/user/beans/VipUpRule;->memberName:Ljava/lang/String;

    return-object v0
.end method

.method public getOperator()Ljava/lang/String;
    .locals 1

    .line 51
    iget-object v0, p0, Lcom/mimikko/user/beans/VipUpRule;->operator:Ljava/lang/String;

    return-object v0
.end method

.method public getRemark()Ljava/lang/String;
    .locals 1

    .line 107
    iget-object v0, p0, Lcom/mimikko/user/beans/VipUpRule;->remark:Ljava/lang/String;

    return-object v0
.end method

.method public getRuleId()Ljava/lang/String;
    .locals 1

    .line 67
    iget-object v0, p0, Lcom/mimikko/user/beans/VipUpRule;->ruleId:Ljava/lang/String;

    return-object v0
.end method

.method public getTargetName()Ljava/lang/String;
    .locals 1

    .line 83
    iget-object v0, p0, Lcom/mimikko/user/beans/VipUpRule;->targetName:Ljava/lang/String;

    return-object v0
.end method

.method public getTargetValue()Ljava/lang/String;
    .locals 1

    .line 59
    iget-object v0, p0, Lcom/mimikko/user/beans/VipUpRule;->targetValue:Ljava/lang/String;

    return-object v0
.end method

.method public getVipId()Ljava/lang/String;
    .locals 1

    .line 123
    iget-object v0, p0, Lcom/mimikko/user/beans/VipUpRule;->vipId:Ljava/lang/String;

    return-object v0
.end method

.method public getVipUpRuleId()Ljava/lang/String;
    .locals 1

    .line 147
    iget-object v0, p0, Lcom/mimikko/user/beans/VipUpRule;->vipUpRuleId:Ljava/lang/String;

    return-object v0
.end method

.method public isCommodityBuyRuleAnd()Z
    .locals 1

    .line 99
    iget-boolean v0, p0, Lcom/mimikko/user/beans/VipUpRule;->commodityBuyRuleAnd:Z

    return v0
.end method

.method public isCommodityBuyRuleNot()Z
    .locals 1

    .line 115
    iget-boolean v0, p0, Lcom/mimikko/user/beans/VipUpRule;->commodityBuyRuleNot:Z

    return v0
.end method

.method public setCommodityBuyRuleAnd(Z)V
    .locals 0

    .line 95
    iput-boolean p1, p0, Lcom/mimikko/user/beans/VipUpRule;->commodityBuyRuleAnd:Z

    return-void
.end method

.method public setCommodityBuyRuleNot(Z)V
    .locals 0

    .line 111
    iput-boolean p1, p0, Lcom/mimikko/user/beans/VipUpRule;->commodityBuyRuleNot:Z

    return-void
.end method

.method public setCreationTime(Ljava/lang/String;)V
    .locals 0

    .line 127
    iput-object p1, p0, Lcom/mimikko/user/beans/VipUpRule;->creationTime:Ljava/lang/String;

    return-void
.end method

.method public setIndex(I)V
    .locals 0

    .line 71
    iput p1, p0, Lcom/mimikko/user/beans/VipUpRule;->index:I

    return-void
.end method

.method public setLastModifyTime(Ljava/lang/String;)V
    .locals 0

    .line 87
    iput-object p1, p0, Lcom/mimikko/user/beans/VipUpRule;->lastModifyTime:Ljava/lang/String;

    return-void
.end method

.method public setMemberName(Ljava/lang/String;)V
    .locals 0

    .line 135
    iput-object p1, p0, Lcom/mimikko/user/beans/VipUpRule;->memberName:Ljava/lang/String;

    return-void
.end method

.method public setOperator(Ljava/lang/String;)V
    .locals 0

    .line 47
    iput-object p1, p0, Lcom/mimikko/user/beans/VipUpRule;->operator:Ljava/lang/String;

    return-void
.end method

.method public setRemark(Ljava/lang/String;)V
    .locals 0

    .line 103
    iput-object p1, p0, Lcom/mimikko/user/beans/VipUpRule;->remark:Ljava/lang/String;

    return-void
.end method

.method public setRuleId(Ljava/lang/String;)V
    .locals 0

    .line 63
    iput-object p1, p0, Lcom/mimikko/user/beans/VipUpRule;->ruleId:Ljava/lang/String;

    return-void
.end method

.method public setTargetName(Ljava/lang/String;)V
    .locals 0

    .line 79
    iput-object p1, p0, Lcom/mimikko/user/beans/VipUpRule;->targetName:Ljava/lang/String;

    return-void
.end method

.method public setTargetValue(Ljava/lang/String;)V
    .locals 0

    .line 55
    iput-object p1, p0, Lcom/mimikko/user/beans/VipUpRule;->targetValue:Ljava/lang/String;

    return-void
.end method

.method public setVipId(Ljava/lang/String;)V
    .locals 0

    .line 119
    iput-object p1, p0, Lcom/mimikko/user/beans/VipUpRule;->vipId:Ljava/lang/String;

    return-void
.end method

.method public setVipUpRuleId(Ljava/lang/String;)V
    .locals 0

    .line 143
    iput-object p1, p0, Lcom/mimikko/user/beans/VipUpRule;->vipUpRuleId:Ljava/lang/String;

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    .line 152
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "VipUpRule{operator = \'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/mimikko/user/beans/VipUpRule;->operator:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v1, 0x27

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v2, ",targetValue = \'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/mimikko/user/beans/VipUpRule;->targetValue:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v2, ",ruleId = \'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/mimikko/user/beans/VipUpRule;->ruleId:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v2, ",index = \'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/mimikko/user/beans/VipUpRule;->index:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v2, ",targetName = \'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/mimikko/user/beans/VipUpRule;->targetName:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v2, ",lastModifyTime = \'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/mimikko/user/beans/VipUpRule;->lastModifyTime:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v2, ",commodityBuyRuleAnd = \'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v2, p0, Lcom/mimikko/user/beans/VipUpRule;->commodityBuyRuleAnd:Z

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v2, ",remark = \'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/mimikko/user/beans/VipUpRule;->remark:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v2, ",commodityBuyRuleNot = \'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v2, p0, Lcom/mimikko/user/beans/VipUpRule;->commodityBuyRuleNot:Z

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v2, ",vipId = \'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/mimikko/user/beans/VipUpRule;->vipId:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v2, ",creationTime = \'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/mimikko/user/beans/VipUpRule;->creationTime:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v2, ",memberName = \'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/mimikko/user/beans/VipUpRule;->memberName:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v2, ",vipUpRuleId = \'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/mimikko/user/beans/VipUpRule;->vipUpRuleId:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v1, "}"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
