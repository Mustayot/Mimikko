.class public Lcom/mimikko/user/beans/UserOwnPage;
.super Ljava/lang/Object;
.source "UserOwnPage.java"


# instance fields
.field private Email:Ljava/lang/String;
    .annotation runtime Ldef/zt;
        value = "Email"
    .end annotation
.end field

.field private avatarUrl:Ljava/lang/String;
    .annotation runtime Ldef/zt;
        value = "AvatarUrl"
    .end annotation
.end field

.field private birthDay:Ljava/lang/String;
    .annotation runtime Ldef/zt;
        value = "birthDay"
    .end annotation
.end field

.field private region:Ljava/lang/String;
    .annotation runtime Ldef/zt;
        value = "Region"
    .end annotation
.end field

.field private servantLevel:I
    .annotation runtime Ldef/zt;
        value = "servantLevel"
    .end annotation
.end field

.field private servantName:Ljava/lang/String;
    .annotation runtime Ldef/zt;
        value = "servantName"
    .end annotation
.end field

.field private sex:I
    .annotation runtime Ldef/zt;
        value = "Sex"
    .end annotation
.end field

.field private signature:Ljava/lang/String;
    .annotation runtime Ldef/zt;
        value = "Signature"
    .end annotation
.end field

.field protected titleList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/mimikko/common/bean/e;",
            ">;"
        }
    .end annotation

    .annotation runtime Ldef/zt;
        value = "TitleList"
    .end annotation
.end field

.field private userName:Ljava/lang/String;
    .annotation runtime Ldef/zt;
        value = "UserName"
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getAvatarUrl()Ljava/lang/String;
    .locals 1

    .line 87
    iget-object v0, p0, Lcom/mimikko/user/beans/UserOwnPage;->avatarUrl:Ljava/lang/String;

    if-nez v0, :cond_0

    const-string v0, ""

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/mimikko/user/beans/UserOwnPage;->avatarUrl:Ljava/lang/String;

    :goto_0
    return-object v0
.end method

.method public getBirthDay()Ljava/lang/String;
    .locals 1

    .line 52
    iget-object v0, p0, Lcom/mimikko/user/beans/UserOwnPage;->birthDay:Ljava/lang/String;

    if-nez v0, :cond_0

    const-string v0, ""

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/mimikko/user/beans/UserOwnPage;->birthDay:Ljava/lang/String;

    :goto_0
    return-object v0
.end method

.method public getEmail()Ljava/lang/String;
    .locals 1

    .line 95
    iget-object v0, p0, Lcom/mimikko/user/beans/UserOwnPage;->Email:Ljava/lang/String;

    if-nez v0, :cond_0

    const-string v0, ""

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/mimikko/user/beans/UserOwnPage;->Email:Ljava/lang/String;

    :goto_0
    return-object v0
.end method

.method public getRegion()Ljava/lang/String;
    .locals 1

    .line 60
    iget-object v0, p0, Lcom/mimikko/user/beans/UserOwnPage;->region:Ljava/lang/String;

    if-nez v0, :cond_0

    const-string v0, ""

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/mimikko/user/beans/UserOwnPage;->region:Ljava/lang/String;

    :goto_0
    return-object v0
.end method

.method public getServantLevel()I
    .locals 1

    .line 44
    iget v0, p0, Lcom/mimikko/user/beans/UserOwnPage;->servantLevel:I

    return v0
.end method

.method public getServantName()Ljava/lang/String;
    .locals 1

    .line 36
    iget-object v0, p0, Lcom/mimikko/user/beans/UserOwnPage;->servantName:Ljava/lang/String;

    if-nez v0, :cond_0

    const-string v0, ""

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/mimikko/user/beans/UserOwnPage;->servantName:Ljava/lang/String;

    :goto_0
    return-object v0
.end method

.method public getSex()I
    .locals 1

    .line 111
    iget v0, p0, Lcom/mimikko/user/beans/UserOwnPage;->sex:I

    return v0
.end method

.method public getSignature()Ljava/lang/String;
    .locals 1

    .line 79
    iget-object v0, p0, Lcom/mimikko/user/beans/UserOwnPage;->signature:Ljava/lang/String;

    if-nez v0, :cond_0

    const-string v0, ""

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/mimikko/user/beans/UserOwnPage;->signature:Ljava/lang/String;

    :goto_0
    return-object v0
.end method

.method public getTitleList()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/mimikko/common/bean/e;",
            ">;"
        }
    .end annotation

    .line 68
    iget-object v0, p0, Lcom/mimikko/user/beans/UserOwnPage;->titleList:Ljava/util/List;

    if-nez v0, :cond_0

    .line 69
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    return-object v0

    .line 71
    :cond_0
    iget-object v0, p0, Lcom/mimikko/user/beans/UserOwnPage;->titleList:Ljava/util/List;

    return-object v0
.end method

.method public getUserName()Ljava/lang/String;
    .locals 1

    .line 103
    iget-object v0, p0, Lcom/mimikko/user/beans/UserOwnPage;->userName:Ljava/lang/String;

    if-nez v0, :cond_0

    const-string v0, ""

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/mimikko/user/beans/UserOwnPage;->userName:Ljava/lang/String;

    :goto_0
    return-object v0
.end method

.method public setAvatarUrl(Ljava/lang/String;)V
    .locals 0

    .line 91
    iput-object p1, p0, Lcom/mimikko/user/beans/UserOwnPage;->avatarUrl:Ljava/lang/String;

    return-void
.end method

.method public setBirthDay(Ljava/lang/String;)V
    .locals 0

    .line 56
    iput-object p1, p0, Lcom/mimikko/user/beans/UserOwnPage;->birthDay:Ljava/lang/String;

    return-void
.end method

.method public setEmail(Ljava/lang/String;)V
    .locals 0

    .line 99
    iput-object p1, p0, Lcom/mimikko/user/beans/UserOwnPage;->Email:Ljava/lang/String;

    return-void
.end method

.method public setRegion(Ljava/lang/String;)V
    .locals 0

    .line 64
    iput-object p1, p0, Lcom/mimikko/user/beans/UserOwnPage;->region:Ljava/lang/String;

    return-void
.end method

.method public setServantLevel(I)V
    .locals 0

    .line 48
    iput p1, p0, Lcom/mimikko/user/beans/UserOwnPage;->servantLevel:I

    return-void
.end method

.method public setServantName(Ljava/lang/String;)V
    .locals 0

    .line 40
    iput-object p1, p0, Lcom/mimikko/user/beans/UserOwnPage;->servantName:Ljava/lang/String;

    return-void
.end method

.method public setSex(I)V
    .locals 0

    .line 115
    iput p1, p0, Lcom/mimikko/user/beans/UserOwnPage;->sex:I

    return-void
.end method

.method public setSignature(Ljava/lang/String;)V
    .locals 0

    .line 83
    iput-object p1, p0, Lcom/mimikko/user/beans/UserOwnPage;->signature:Ljava/lang/String;

    return-void
.end method

.method public setTitleList(Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/mimikko/common/bean/e;",
            ">;)V"
        }
    .end annotation

    .line 75
    iput-object p1, p0, Lcom/mimikko/user/beans/UserOwnPage;->titleList:Ljava/util/List;

    return-void
.end method

.method public setUserName(Ljava/lang/String;)V
    .locals 0

    .line 107
    iput-object p1, p0, Lcom/mimikko/user/beans/UserOwnPage;->userName:Ljava/lang/String;

    return-void
.end method
