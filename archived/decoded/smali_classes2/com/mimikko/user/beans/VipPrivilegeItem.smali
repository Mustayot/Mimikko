.class public Lcom/mimikko/user/beans/VipPrivilegeItem;
.super Ljava/lang/Object;
.source "VipPrivilegeItem.java"


# instance fields
.field public coinPercent:I
    .annotation runtime Ldef/zt;
        value = "coinPercent"
    .end annotation
.end field

.field public expPercent:I
    .annotation runtime Ldef/zt;
        value = "expPercent"
    .end annotation
.end field

.field public extraCoins:I
    .annotation runtime Ldef/zt;
        value = "extraCoins"
    .end annotation
.end field

.field public extraExp:I
    .annotation runtime Ldef/zt;
        value = "extraExp"
    .end annotation
.end field

.field public hourEnergy:I
    .annotation runtime Ldef/zt;
        value = "hourEnergy"
    .end annotation
.end field

.field public level:I
    .annotation runtime Ldef/zt;
        value = "level"
    .end annotation
.end field

.field public lovePercent:I
    .annotation runtime Ldef/zt;
        value = "lovePercent"
    .end annotation
.end field

.field public maxEnergy:I
    .annotation runtime Ldef/zt;
        value = "maxEnergy"
    .end annotation
.end field

.field public remarkDays:I
    .annotation runtime Ldef/zt;
        value = "remarkDays"
    .end annotation
.end field

.field public resignCardCount:I
    .annotation runtime Ldef/zt;
        value = "resignCardCount"
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    const/4 v1, 0x0

    if-eqz p1, :cond_3

    .line 73
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    if-eq v2, v3, :cond_1

    goto :goto_1

    .line 74
    :cond_1
    check-cast p1, Lcom/mimikko/user/beans/VipPrivilegeItem;

    .line 75
    iget v2, p0, Lcom/mimikko/user/beans/VipPrivilegeItem;->level:I

    iget v3, p1, Lcom/mimikko/user/beans/VipPrivilegeItem;->level:I

    if-ne v2, v3, :cond_2

    iget v2, p0, Lcom/mimikko/user/beans/VipPrivilegeItem;->maxEnergy:I

    iget v3, p1, Lcom/mimikko/user/beans/VipPrivilegeItem;->maxEnergy:I

    if-ne v2, v3, :cond_2

    iget v2, p0, Lcom/mimikko/user/beans/VipPrivilegeItem;->extraExp:I

    iget v3, p1, Lcom/mimikko/user/beans/VipPrivilegeItem;->extraExp:I

    if-ne v2, v3, :cond_2

    iget v2, p0, Lcom/mimikko/user/beans/VipPrivilegeItem;->hourEnergy:I

    iget v3, p1, Lcom/mimikko/user/beans/VipPrivilegeItem;->hourEnergy:I

    if-ne v2, v3, :cond_2

    iget v2, p0, Lcom/mimikko/user/beans/VipPrivilegeItem;->resignCardCount:I

    iget v3, p1, Lcom/mimikko/user/beans/VipPrivilegeItem;->resignCardCount:I

    if-ne v2, v3, :cond_2

    iget v2, p0, Lcom/mimikko/user/beans/VipPrivilegeItem;->extraCoins:I

    iget v3, p1, Lcom/mimikko/user/beans/VipPrivilegeItem;->extraCoins:I

    if-ne v2, v3, :cond_2

    iget v2, p0, Lcom/mimikko/user/beans/VipPrivilegeItem;->coinPercent:I

    iget v3, p1, Lcom/mimikko/user/beans/VipPrivilegeItem;->coinPercent:I

    if-ne v2, v3, :cond_2

    iget v2, p0, Lcom/mimikko/user/beans/VipPrivilegeItem;->lovePercent:I

    iget v3, p1, Lcom/mimikko/user/beans/VipPrivilegeItem;->lovePercent:I

    if-ne v2, v3, :cond_2

    iget v2, p0, Lcom/mimikko/user/beans/VipPrivilegeItem;->expPercent:I

    iget v3, p1, Lcom/mimikko/user/beans/VipPrivilegeItem;->expPercent:I

    if-ne v2, v3, :cond_2

    iget v2, p0, Lcom/mimikko/user/beans/VipPrivilegeItem;->remarkDays:I

    iget p1, p1, Lcom/mimikko/user/beans/VipPrivilegeItem;->remarkDays:I

    if-ne v2, p1, :cond_2

    goto :goto_0

    :cond_2
    const/4 v0, 0x0

    :goto_0
    return v0

    :cond_3
    :goto_1
    return v1
.end method

.method public hashCode()I
    .locals 3

    const/16 v0, 0xa

    .line 90
    new-array v0, v0, [Ljava/lang/Object;

    iget v1, p0, Lcom/mimikko/user/beans/VipPrivilegeItem;->level:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x0

    aput-object v1, v0, v2

    iget v1, p0, Lcom/mimikko/user/beans/VipPrivilegeItem;->maxEnergy:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x1

    aput-object v1, v0, v2

    iget v1, p0, Lcom/mimikko/user/beans/VipPrivilegeItem;->extraExp:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x2

    aput-object v1, v0, v2

    iget v1, p0, Lcom/mimikko/user/beans/VipPrivilegeItem;->hourEnergy:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x3

    aput-object v1, v0, v2

    iget v1, p0, Lcom/mimikko/user/beans/VipPrivilegeItem;->resignCardCount:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x4

    aput-object v1, v0, v2

    iget v1, p0, Lcom/mimikko/user/beans/VipPrivilegeItem;->extraCoins:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x5

    aput-object v1, v0, v2

    iget v1, p0, Lcom/mimikko/user/beans/VipPrivilegeItem;->coinPercent:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x6

    aput-object v1, v0, v2

    iget v1, p0, Lcom/mimikko/user/beans/VipPrivilegeItem;->lovePercent:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x7

    aput-object v1, v0, v2

    iget v1, p0, Lcom/mimikko/user/beans/VipPrivilegeItem;->expPercent:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/16 v2, 0x8

    aput-object v1, v0, v2

    iget v1, p0, Lcom/mimikko/user/beans/VipPrivilegeItem;->remarkDays:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/16 v2, 0x9

    aput-object v1, v0, v2

    invoke-static {v0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result v0

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 95
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "VipPrivilegeItem{level="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/mimikko/user/beans/VipPrivilegeItem;->level:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", maxEnergy="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/mimikko/user/beans/VipPrivilegeItem;->maxEnergy:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", extraExp="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/mimikko/user/beans/VipPrivilegeItem;->extraExp:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", hourEnergy="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/mimikko/user/beans/VipPrivilegeItem;->hourEnergy:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", resignCardCount="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/mimikko/user/beans/VipPrivilegeItem;->resignCardCount:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", extraCoins="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/mimikko/user/beans/VipPrivilegeItem;->extraCoins:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", coinPercent="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/mimikko/user/beans/VipPrivilegeItem;->coinPercent:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", lovePercent="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/mimikko/user/beans/VipPrivilegeItem;->lovePercent:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", expPercent="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/mimikko/user/beans/VipPrivilegeItem;->expPercent:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", remarkDays="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/mimikko/user/beans/VipPrivilegeItem;->remarkDays:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const/16 v1, 0x7d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
