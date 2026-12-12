.class public Lcom/mimikko/user/beans/UserTitle;
.super Ljava/lang/Object;
.source "UserTitle.java"


# instance fields
.field private access:Ljava/lang/String;
    .annotation runtime Ldef/zt;
        value = "Access"
    .end annotation
.end field

.field private description:Ljava/lang/String;
    .annotation runtime Ldef/zt;
        value = "Description"
    .end annotation
.end field

.field private iconUrl:Ljava/lang/String;
    .annotation runtime Ldef/zt;
        value = "IconUrl"
    .end annotation
.end field

.field private maxSelectCount:I
    .annotation runtime Ldef/zt;
        value = "MaxSelectCount"
    .end annotation
.end field

.field private name:Ljava/lang/String;
    .annotation runtime Ldef/zt;
        value = "Name"
    .end annotation
.end field

.field private own:Z
    .annotation runtime Ldef/zt;
        value = "IsOwn"
    .end annotation
.end field

.field private selectIndex:I
    .annotation runtime Ldef/zt;
        value = "SelectIndex"
    .end annotation
.end field

.field private titleId:Ljava/lang/String;
    .annotation runtime Ldef/zt;
        value = "TitleId"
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
.method public equals(Ljava/lang/Object;)Z
    .locals 1

    if-ne p1, p0, :cond_0

    const/4 p1, 0x1

    return p1

    .line 119
    :cond_0
    instance-of v0, p1, Lcom/mimikko/user/beans/UserTitle;

    if-eqz v0, :cond_1

    .line 120
    iget-object v0, p0, Lcom/mimikko/user/beans/UserTitle;->iconUrl:Ljava/lang/String;

    check-cast p1, Lcom/mimikko/user/beans/UserTitle;

    iget-object p1, p1, Lcom/mimikko/user/beans/UserTitle;->iconUrl:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    return p1

    :cond_1
    const/4 p1, 0x0

    return p1
.end method

.method public getAccess()Ljava/lang/String;
    .locals 1

    .line 88
    iget-object v0, p0, Lcom/mimikko/user/beans/UserTitle;->access:Ljava/lang/String;

    return-object v0
.end method

.method public getDescription()Ljava/lang/String;
    .locals 1

    .line 40
    iget-object v0, p0, Lcom/mimikko/user/beans/UserTitle;->description:Ljava/lang/String;

    return-object v0
.end method

.method public getIconUrl()Ljava/lang/String;
    .locals 1

    .line 32
    iget-object v0, p0, Lcom/mimikko/user/beans/UserTitle;->iconUrl:Ljava/lang/String;

    return-object v0
.end method

.method public getMaxSelectCount()I
    .locals 1

    .line 80
    iget v0, p0, Lcom/mimikko/user/beans/UserTitle;->maxSelectCount:I

    return v0
.end method

.method public getName()Ljava/lang/String;
    .locals 1

    .line 64
    iget-object v0, p0, Lcom/mimikko/user/beans/UserTitle;->name:Ljava/lang/String;

    return-object v0
.end method

.method public getSelectIndex()I
    .locals 1

    .line 72
    iget v0, p0, Lcom/mimikko/user/beans/UserTitle;->selectIndex:I

    return v0
.end method

.method public getTitleId()Ljava/lang/String;
    .locals 1

    .line 56
    iget-object v0, p0, Lcom/mimikko/user/beans/UserTitle;->titleId:Ljava/lang/String;

    return-object v0
.end method

.method public hashCode()I
    .locals 1

    .line 111
    iget-object v0, p0, Lcom/mimikko/user/beans/UserTitle;->iconUrl:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    return v0
.end method

.method public isOwn()Z
    .locals 1

    .line 48
    iget-boolean v0, p0, Lcom/mimikko/user/beans/UserTitle;->own:Z

    return v0
.end method

.method public setAccess(Ljava/lang/String;)V
    .locals 0

    .line 92
    iput-object p1, p0, Lcom/mimikko/user/beans/UserTitle;->access:Ljava/lang/String;

    return-void
.end method

.method public setDescription(Ljava/lang/String;)V
    .locals 0

    .line 44
    iput-object p1, p0, Lcom/mimikko/user/beans/UserTitle;->description:Ljava/lang/String;

    return-void
.end method

.method public setIconUrl(Ljava/lang/String;)V
    .locals 0

    .line 36
    iput-object p1, p0, Lcom/mimikko/user/beans/UserTitle;->iconUrl:Ljava/lang/String;

    return-void
.end method

.method public setMaxSelectCount(I)V
    .locals 0

    .line 84
    iput p1, p0, Lcom/mimikko/user/beans/UserTitle;->maxSelectCount:I

    return-void
.end method

.method public setName(Ljava/lang/String;)V
    .locals 0

    .line 68
    iput-object p1, p0, Lcom/mimikko/user/beans/UserTitle;->name:Ljava/lang/String;

    return-void
.end method

.method public setOwn(Z)V
    .locals 0

    .line 52
    iput-boolean p1, p0, Lcom/mimikko/user/beans/UserTitle;->own:Z

    return-void
.end method

.method public setSelectIndex(I)V
    .locals 0

    .line 76
    iput p1, p0, Lcom/mimikko/user/beans/UserTitle;->selectIndex:I

    return-void
.end method

.method public setTitleId(Ljava/lang/String;)V
    .locals 0

    .line 60
    iput-object p1, p0, Lcom/mimikko/user/beans/UserTitle;->titleId:Ljava/lang/String;

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    .line 97
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "UserTitle{iconUrl=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/mimikko/user/beans/UserTitle;->iconUrl:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v1, 0x27

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v2, ", description=\'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/mimikko/user/beans/UserTitle;->description:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v2, ", own="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v2, p0, Lcom/mimikko/user/beans/UserTitle;->own:Z

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, ", titleId=\'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/mimikko/user/beans/UserTitle;->titleId:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v2, ", name=\'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/mimikko/user/beans/UserTitle;->name:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v1, ", selectIndex="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/mimikko/user/beans/UserTitle;->selectIndex:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", maxSelectCount="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/mimikko/user/beans/UserTitle;->maxSelectCount:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", access="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/mimikko/user/beans/UserTitle;->access:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v1, 0x7d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
