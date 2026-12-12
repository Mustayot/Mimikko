.class public Lcom/mimikko/servant/beans/RewardInfo;
.super Ljava/lang/Object;
.source "RewardInfo.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mimikko/servant/beans/RewardInfo$NickName;,
        Lcom/mimikko/servant/beans/RewardInfo$Level;
    }
.end annotation


# instance fields
.field private energy:I
    .annotation runtime Ldef/zt;
        value = "Energy"
    .end annotation
.end field

.field private level:I
    .annotation runtime Ldef/zt;
        value = "Level"
    .end annotation
.end field

.field private levelInfo:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/mimikko/servant/beans/RewardInfo$Level;",
            ">;"
        }
    .end annotation

    .annotation runtime Ldef/zt;
        value = "AssistLevels"
    .end annotation
.end field

.field private love:I
    .annotation runtime Ldef/zt;
        value = "Favorability"
    .end annotation
.end field

.field private maxEnergy:I
    .annotation runtime Ldef/zt;
        value = "MaxEnergy"
    .end annotation
.end field

.field private maxLove:I
    .annotation runtime Ldef/zt;
        value = "MaxFavorability"
    .end annotation
.end field

.field private nickNames:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/mimikko/servant/beans/RewardInfo$NickName;",
            ">;"
        }
    .end annotation

    .annotation runtime Ldef/zt;
        value = "NicekNames"
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getEnergy()I
    .locals 1

    .line 58
    iget v0, p0, Lcom/mimikko/servant/beans/RewardInfo;->energy:I

    return v0
.end method

.method public getLevel()I
    .locals 1

    .line 50
    iget v0, p0, Lcom/mimikko/servant/beans/RewardInfo;->level:I

    return v0
.end method

.method public getLevelInfo()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/mimikko/servant/beans/RewardInfo$Level;",
            ">;"
        }
    .end annotation

    .line 74
    iget-object v0, p0, Lcom/mimikko/servant/beans/RewardInfo;->levelInfo:Ljava/util/List;

    return-object v0
.end method

.method public getLove()I
    .locals 1

    .line 34
    iget v0, p0, Lcom/mimikko/servant/beans/RewardInfo;->love:I

    return v0
.end method

.method public getMaxEnergy()I
    .locals 1

    .line 66
    iget v0, p0, Lcom/mimikko/servant/beans/RewardInfo;->maxEnergy:I

    return v0
.end method

.method public getMaxlove()I
    .locals 1

    .line 42
    iget v0, p0, Lcom/mimikko/servant/beans/RewardInfo;->maxLove:I

    return v0
.end method

.method public getNickNames()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/mimikko/servant/beans/RewardInfo$NickName;",
            ">;"
        }
    .end annotation

    .line 82
    iget-object v0, p0, Lcom/mimikko/servant/beans/RewardInfo;->nickNames:Ljava/util/List;

    return-object v0
.end method

.method public setEnergy(I)V
    .locals 0

    .line 62
    iput p1, p0, Lcom/mimikko/servant/beans/RewardInfo;->energy:I

    return-void
.end method

.method public setLevel(I)V
    .locals 0

    .line 54
    iput p1, p0, Lcom/mimikko/servant/beans/RewardInfo;->level:I

    return-void
.end method

.method public setLevelInfo(Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/mimikko/servant/beans/RewardInfo$Level;",
            ">;)V"
        }
    .end annotation

    .line 78
    iput-object p1, p0, Lcom/mimikko/servant/beans/RewardInfo;->levelInfo:Ljava/util/List;

    return-void
.end method

.method public setLove(I)V
    .locals 0

    .line 38
    iput p1, p0, Lcom/mimikko/servant/beans/RewardInfo;->love:I

    return-void
.end method

.method public setMaxEnergy(I)V
    .locals 0

    .line 70
    iput p1, p0, Lcom/mimikko/servant/beans/RewardInfo;->maxEnergy:I

    return-void
.end method

.method public setMaxlove(I)V
    .locals 0

    .line 46
    iput p1, p0, Lcom/mimikko/servant/beans/RewardInfo;->maxLove:I

    return-void
.end method

.method public setNickNames(Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/mimikko/servant/beans/RewardInfo$NickName;",
            ">;)V"
        }
    .end annotation

    .line 86
    iput-object p1, p0, Lcom/mimikko/servant/beans/RewardInfo;->nickNames:Ljava/util/List;

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 91
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "RewardInfo{love="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/mimikko/servant/beans/RewardInfo;->love:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", maxLove="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/mimikko/servant/beans/RewardInfo;->maxLove:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", level="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/mimikko/servant/beans/RewardInfo;->level:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", energy="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/mimikko/servant/beans/RewardInfo;->energy:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", maxEnergy="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/mimikko/servant/beans/RewardInfo;->maxEnergy:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", levelInfo="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/mimikko/servant/beans/RewardInfo;->levelInfo:Ljava/util/List;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", nickNames="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/mimikko/servant/beans/RewardInfo;->nickNames:Ljava/util/List;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const/16 v1, 0x7d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
