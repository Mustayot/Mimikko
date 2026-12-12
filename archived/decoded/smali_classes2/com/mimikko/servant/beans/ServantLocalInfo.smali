.class public Lcom/mimikko/servant/beans/ServantLocalInfo;
.super Ljava/lang/Object;
.source "ServantLocalInfo.java"


# instance fields
.field private appearanceDisplayName:Ljava/lang/String;

.field private appearanceId:Ljava/lang/String;

.field private colorId:Ljava/lang/String;

.field private colorName:Ljava/lang/String;

.field private id:Ljava/lang/String;

.field private lan:Ljava/lang/String;

.field private level:I

.field private nickName:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getAppearanceDisplayName()Ljava/lang/String;
    .locals 1

    .line 36
    iget-object v0, p0, Lcom/mimikko/servant/beans/ServantLocalInfo;->appearanceDisplayName:Ljava/lang/String;

    return-object v0
.end method

.method public getAppearanceId()Ljava/lang/String;
    .locals 1

    .line 28
    iget-object v0, p0, Lcom/mimikko/servant/beans/ServantLocalInfo;->appearanceId:Ljava/lang/String;

    return-object v0
.end method

.method public getColorId()Ljava/lang/String;
    .locals 1

    .line 44
    iget-object v0, p0, Lcom/mimikko/servant/beans/ServantLocalInfo;->colorId:Ljava/lang/String;

    return-object v0
.end method

.method public getColorName()Ljava/lang/String;
    .locals 1

    .line 52
    iget-object v0, p0, Lcom/mimikko/servant/beans/ServantLocalInfo;->colorName:Ljava/lang/String;

    return-object v0
.end method

.method public getId()Ljava/lang/String;
    .locals 1

    .line 20
    iget-object v0, p0, Lcom/mimikko/servant/beans/ServantLocalInfo;->id:Ljava/lang/String;

    return-object v0
.end method

.method public getLan()Ljava/lang/String;
    .locals 1

    .line 60
    iget-object v0, p0, Lcom/mimikko/servant/beans/ServantLocalInfo;->lan:Ljava/lang/String;

    return-object v0
.end method

.method public getLevel()I
    .locals 1

    .line 68
    iget v0, p0, Lcom/mimikko/servant/beans/ServantLocalInfo;->level:I

    return v0
.end method

.method public getNickName()Ljava/lang/String;
    .locals 1

    .line 76
    iget-object v0, p0, Lcom/mimikko/servant/beans/ServantLocalInfo;->nickName:Ljava/lang/String;

    return-object v0
.end method

.method public setAppearanceDisplayName(Ljava/lang/String;)V
    .locals 0

    .line 40
    iput-object p1, p0, Lcom/mimikko/servant/beans/ServantLocalInfo;->appearanceDisplayName:Ljava/lang/String;

    return-void
.end method

.method public setAppearanceId(Ljava/lang/String;)V
    .locals 0

    .line 32
    iput-object p1, p0, Lcom/mimikko/servant/beans/ServantLocalInfo;->appearanceId:Ljava/lang/String;

    return-void
.end method

.method public setColorId(Ljava/lang/String;)V
    .locals 0

    .line 48
    iput-object p1, p0, Lcom/mimikko/servant/beans/ServantLocalInfo;->colorId:Ljava/lang/String;

    return-void
.end method

.method public setColorName(Ljava/lang/String;)V
    .locals 0

    .line 56
    iput-object p1, p0, Lcom/mimikko/servant/beans/ServantLocalInfo;->colorName:Ljava/lang/String;

    return-void
.end method

.method public setId(Ljava/lang/String;)V
    .locals 0

    .line 24
    iput-object p1, p0, Lcom/mimikko/servant/beans/ServantLocalInfo;->id:Ljava/lang/String;

    return-void
.end method

.method public setLan(Ljava/lang/String;)V
    .locals 0

    .line 64
    iput-object p1, p0, Lcom/mimikko/servant/beans/ServantLocalInfo;->lan:Ljava/lang/String;

    return-void
.end method

.method public setLevel(I)V
    .locals 0

    .line 72
    iput p1, p0, Lcom/mimikko/servant/beans/ServantLocalInfo;->level:I

    return-void
.end method

.method public setNickName(Ljava/lang/String;)V
    .locals 0

    .line 80
    iput-object p1, p0, Lcom/mimikko/servant/beans/ServantLocalInfo;->nickName:Ljava/lang/String;

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    .line 85
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "ServantLocalInfo{id=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/mimikko/servant/beans/ServantLocalInfo;->id:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v1, 0x27

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v2, ", appearanceId=\'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/mimikko/servant/beans/ServantLocalInfo;->appearanceId:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v2, ", appearanceDisplayName=\'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/mimikko/servant/beans/ServantLocalInfo;->appearanceDisplayName:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v2, ", colorId=\'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/mimikko/servant/beans/ServantLocalInfo;->colorId:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v2, ", colorName=\'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/mimikko/servant/beans/ServantLocalInfo;->colorName:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v2, ", lan=\'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/mimikko/servant/beans/ServantLocalInfo;->lan:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v2, ", nickName=\'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/mimikko/servant/beans/ServantLocalInfo;->nickName:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v1, ", level="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/mimikko/servant/beans/ServantLocalInfo;->level:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const/16 v1, 0x7d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
