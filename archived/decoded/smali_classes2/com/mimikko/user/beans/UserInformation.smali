.class public Lcom/mimikko/user/beans/UserInformation;
.super Ljava/lang/Object;
.source "UserInformation.java"

# interfaces
.implements Lcom/mimikko/common/network/d;
.implements Ljava/lang/Cloneable;


# instance fields
.field private UIName:Ljava/lang/String;
    .annotation runtime Ldef/zt;
        value = "UIName"
    .end annotation
.end field

.field private avatarUrl:Ljava/lang/String;
    .annotation runtime Ldef/zt;
        value = "AvatarUrl"
    .end annotation
.end field

.field private backgroundUrl:Ljava/lang/String;
    .annotation runtime Ldef/zt;
        value = "BackgroundUrl"
    .end annotation
.end field

.field private birthday:Ljava/lang/String;
    .annotation runtime Ldef/zt;
        value = "Birthday"
    .end annotation
.end field

.field private coins:I
    .annotation runtime Ldef/zt;
        value = "Coin"
    .end annotation
.end field

.field private creationTime:Ljava/lang/String;
    .annotation runtime Ldef/zt;
        value = "CreationTime"
    .end annotation
.end field

.field private exp:I
    .annotation runtime Ldef/zt;
        value = "Exp"
    .end annotation
.end field

.field private fuzziness:I
    .annotation runtime Ldef/zt;
        value = "Fuzziness"
    .end annotation
.end field

.field private identity:I
    .annotation runtime Ldef/zt;
        value = "Identity"
    .end annotation
.end field

.field private isUse:Z
    .annotation runtime Ldef/zt;
        value = "CustormValid"
    .end annotation
.end field

.field private level:I
    .annotation runtime Ldef/zt;
        value = "Level"
    .end annotation
.end field

.field private maxExp:I
    .annotation runtime Ldef/zt;
        value = "MaxExp"
    .end annotation
.end field

.field private professionId:Ljava/lang/String;
    .annotation runtime Ldef/zt;
        value = "ProfessionId"
    .end annotation
.end field

.field protected professionName:Ljava/lang/String;
    .annotation runtime Ldef/zt;
        value = "ProfessionName"
    .end annotation
.end field

.field private raceId:Ljava/lang/String;
    .annotation runtime Ldef/zt;
        value = "RaceId"
    .end annotation
.end field

.field protected raceName:Ljava/lang/String;
    .annotation runtime Ldef/zt;
        value = "RaceName"
    .end annotation
.end field

.field private region:Ljava/lang/String;
    .annotation runtime Ldef/zt;
        value = "Region"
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

.field private themeColor:I
    .annotation runtime Ldef/zt;
        value = "ThemeColor"
    .end annotation
.end field

.field private themeTypeId:I
    .annotation runtime Ldef/zt;
        value = "themeType"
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

.field private transparency:I
    .annotation runtime Ldef/zt;
        value = "Pellucidity"
    .end annotation
.end field

.field private userId:Ljava/lang/String;
    .annotation runtime Ldef/zt;
        value = "UserId"
    .end annotation
.end field

.field private userInformationId:Ljava/lang/String;
    .annotation runtime Ldef/zt;
        value = "UserInformationId"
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

    .line 277
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public clone()Lcom/mimikko/user/beans/UserInformation;
    .locals 2

    .line 348
    :try_start_0
    invoke-super {p0}, Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    .line 349
    instance-of v1, v0, Lcom/mimikko/user/beans/UserInformation;

    if-eqz v1, :cond_0

    .line 350
    check-cast v0, Lcom/mimikko/user/beans/UserInformation;
    :try_end_0
    .catch Ljava/lang/CloneNotSupportedException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    move-exception v0

    .line 353
    invoke-virtual {v0}, Ljava/lang/CloneNotSupportedException;->printStackTrace()V

    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public bridge synthetic clone()Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/CloneNotSupportedException;
        }
    .end annotation

    .line 18
    invoke-virtual {p0}, Lcom/mimikko/user/beans/UserInformation;->clone()Lcom/mimikko/user/beans/UserInformation;

    move-result-object v0

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    const/4 v1, 0x0

    if-eqz p1, :cond_3

    .line 315
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    if-eq v2, v3, :cond_1

    goto/16 :goto_1

    .line 317
    :cond_1
    check-cast p1, Lcom/mimikko/user/beans/UserInformation;

    .line 318
    iget v2, p0, Lcom/mimikko/user/beans/UserInformation;->exp:I

    iget v3, p1, Lcom/mimikko/user/beans/UserInformation;->exp:I

    if-ne v2, v3, :cond_2

    iget v2, p0, Lcom/mimikko/user/beans/UserInformation;->maxExp:I

    iget v3, p1, Lcom/mimikko/user/beans/UserInformation;->maxExp:I

    if-ne v2, v3, :cond_2

    iget v2, p0, Lcom/mimikko/user/beans/UserInformation;->level:I

    iget v3, p1, Lcom/mimikko/user/beans/UserInformation;->level:I

    if-ne v2, v3, :cond_2

    iget v2, p0, Lcom/mimikko/user/beans/UserInformation;->coins:I

    iget v3, p1, Lcom/mimikko/user/beans/UserInformation;->coins:I

    if-ne v2, v3, :cond_2

    iget v2, p0, Lcom/mimikko/user/beans/UserInformation;->sex:I

    iget v3, p1, Lcom/mimikko/user/beans/UserInformation;->sex:I

    if-ne v2, v3, :cond_2

    iget v2, p0, Lcom/mimikko/user/beans/UserInformation;->transparency:I

    iget v3, p1, Lcom/mimikko/user/beans/UserInformation;->transparency:I

    if-ne v2, v3, :cond_2

    iget v2, p0, Lcom/mimikko/user/beans/UserInformation;->fuzziness:I

    iget v3, p1, Lcom/mimikko/user/beans/UserInformation;->fuzziness:I

    if-ne v2, v3, :cond_2

    iget v2, p0, Lcom/mimikko/user/beans/UserInformation;->themeColor:I

    iget v3, p1, Lcom/mimikko/user/beans/UserInformation;->themeColor:I

    if-ne v2, v3, :cond_2

    iget-boolean v2, p0, Lcom/mimikko/user/beans/UserInformation;->isUse:Z

    iget-boolean v3, p1, Lcom/mimikko/user/beans/UserInformation;->isUse:Z

    if-ne v2, v3, :cond_2

    iget v2, p0, Lcom/mimikko/user/beans/UserInformation;->identity:I

    iget v3, p1, Lcom/mimikko/user/beans/UserInformation;->identity:I

    if-ne v2, v3, :cond_2

    iget-object v2, p0, Lcom/mimikko/user/beans/UserInformation;->userInformationId:Ljava/lang/String;

    iget-object v3, p1, Lcom/mimikko/user/beans/UserInformation;->userInformationId:Ljava/lang/String;

    .line 328
    invoke-static {v2, v3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    iget-object v2, p0, Lcom/mimikko/user/beans/UserInformation;->raceId:Ljava/lang/String;

    iget-object v3, p1, Lcom/mimikko/user/beans/UserInformation;->raceId:Ljava/lang/String;

    .line 329
    invoke-static {v2, v3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    iget-object v2, p0, Lcom/mimikko/user/beans/UserInformation;->professionId:Ljava/lang/String;

    iget-object v3, p1, Lcom/mimikko/user/beans/UserInformation;->professionId:Ljava/lang/String;

    .line 330
    invoke-static {v2, v3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    iget-object v2, p0, Lcom/mimikko/user/beans/UserInformation;->userId:Ljava/lang/String;

    iget-object v3, p1, Lcom/mimikko/user/beans/UserInformation;->userId:Ljava/lang/String;

    .line 331
    invoke-static {v2, v3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    iget-object v2, p0, Lcom/mimikko/user/beans/UserInformation;->userName:Ljava/lang/String;

    iget-object v3, p1, Lcom/mimikko/user/beans/UserInformation;->userName:Ljava/lang/String;

    .line 332
    invoke-static {v2, v3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    iget-object v2, p0, Lcom/mimikko/user/beans/UserInformation;->birthday:Ljava/lang/String;

    iget-object v3, p1, Lcom/mimikko/user/beans/UserInformation;->birthday:Ljava/lang/String;

    .line 333
    invoke-static {v2, v3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    iget-object v2, p0, Lcom/mimikko/user/beans/UserInformation;->creationTime:Ljava/lang/String;

    iget-object v3, p1, Lcom/mimikko/user/beans/UserInformation;->creationTime:Ljava/lang/String;

    .line 334
    invoke-static {v2, v3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    iget-object v2, p0, Lcom/mimikko/user/beans/UserInformation;->avatarUrl:Ljava/lang/String;

    iget-object v3, p1, Lcom/mimikko/user/beans/UserInformation;->avatarUrl:Ljava/lang/String;

    .line 335
    invoke-static {v2, v3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    iget-object v2, p0, Lcom/mimikko/user/beans/UserInformation;->region:Ljava/lang/String;

    iget-object v3, p1, Lcom/mimikko/user/beans/UserInformation;->region:Ljava/lang/String;

    .line 336
    invoke-static {v2, v3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    iget-object v2, p0, Lcom/mimikko/user/beans/UserInformation;->signature:Ljava/lang/String;

    iget-object v3, p1, Lcom/mimikko/user/beans/UserInformation;->signature:Ljava/lang/String;

    .line 337
    invoke-static {v2, v3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    iget-object v2, p0, Lcom/mimikko/user/beans/UserInformation;->backgroundUrl:Ljava/lang/String;

    iget-object v3, p1, Lcom/mimikko/user/beans/UserInformation;->backgroundUrl:Ljava/lang/String;

    .line 338
    invoke-static {v2, v3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    iget-object v2, p0, Lcom/mimikko/user/beans/UserInformation;->UIName:Ljava/lang/String;

    iget-object v3, p1, Lcom/mimikko/user/beans/UserInformation;->UIName:Ljava/lang/String;

    .line 339
    invoke-static {v2, v3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    iget-object v2, p0, Lcom/mimikko/user/beans/UserInformation;->raceName:Ljava/lang/String;

    iget-object v3, p1, Lcom/mimikko/user/beans/UserInformation;->raceName:Ljava/lang/String;

    .line 340
    invoke-static {v2, v3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    iget-object v2, p0, Lcom/mimikko/user/beans/UserInformation;->titleList:Ljava/util/List;

    iget-object v3, p1, Lcom/mimikko/user/beans/UserInformation;->titleList:Ljava/util/List;

    .line 341
    invoke-static {v2, v3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    iget-object v2, p0, Lcom/mimikko/user/beans/UserInformation;->professionName:Ljava/lang/String;

    iget-object p1, p1, Lcom/mimikko/user/beans/UserInformation;->professionName:Ljava/lang/String;

    .line 342
    invoke-static {v2, p1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    goto :goto_0

    :cond_2
    const/4 v0, 0x0

    :goto_0
    return v0

    :cond_3
    :goto_1
    return v1
.end method

.method public getAvatarUrl()Ljava/lang/String;
    .locals 1

    .line 165
    iget-object v0, p0, Lcom/mimikko/user/beans/UserInformation;->avatarUrl:Ljava/lang/String;

    if-nez v0, :cond_0

    const-string v0, ""

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/mimikko/user/beans/UserInformation;->avatarUrl:Ljava/lang/String;

    :goto_0
    return-object v0
.end method

.method public getBackgroundUrl()Ljava/lang/String;
    .locals 1

    .line 197
    iget-object v0, p0, Lcom/mimikko/user/beans/UserInformation;->backgroundUrl:Ljava/lang/String;

    if-nez v0, :cond_0

    const-string v0, ""

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/mimikko/user/beans/UserInformation;->backgroundUrl:Ljava/lang/String;

    :goto_0
    return-object v0
.end method

.method public getBirthday()Ljava/lang/String;
    .locals 1

    .line 149
    iget-object v0, p0, Lcom/mimikko/user/beans/UserInformation;->birthday:Ljava/lang/String;

    if-nez v0, :cond_0

    const-string v0, ""

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/mimikko/user/beans/UserInformation;->birthday:Ljava/lang/String;

    :goto_0
    return-object v0
.end method

.method public getCoins()I
    .locals 1

    .line 265
    iget v0, p0, Lcom/mimikko/user/beans/UserInformation;->coins:I

    return v0
.end method

.method public getCreationTime()Ljava/lang/String;
    .locals 1

    .line 157
    iget-object v0, p0, Lcom/mimikko/user/beans/UserInformation;->creationTime:Ljava/lang/String;

    if-nez v0, :cond_0

    const-string v0, ""

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/mimikko/user/beans/UserInformation;->creationTime:Ljava/lang/String;

    :goto_0
    return-object v0
.end method

.method public getExp()I
    .locals 1

    .line 253
    iget v0, p0, Lcom/mimikko/user/beans/UserInformation;->exp:I

    return v0
.end method

.method public getFuzziness()I
    .locals 1

    .line 213
    iget v0, p0, Lcom/mimikko/user/beans/UserInformation;->fuzziness:I

    return v0
.end method

.method public getIdentity()I
    .locals 1

    .line 237
    iget v0, p0, Lcom/mimikko/user/beans/UserInformation;->identity:I

    return v0
.end method

.method public getLevel()I
    .locals 1

    .line 261
    iget v0, p0, Lcom/mimikko/user/beans/UserInformation;->level:I

    return v0
.end method

.method public getMaxExp()I
    .locals 1

    .line 257
    iget v0, p0, Lcom/mimikko/user/beans/UserInformation;->maxExp:I

    return v0
.end method

.method public getProfessionId()Ljava/lang/String;
    .locals 1

    .line 133
    iget-object v0, p0, Lcom/mimikko/user/beans/UserInformation;->professionId:Ljava/lang/String;

    if-nez v0, :cond_0

    const-string v0, ""

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/mimikko/user/beans/UserInformation;->professionId:Ljava/lang/String;

    :goto_0
    return-object v0
.end method

.method public getProfessionName()Ljava/lang/String;
    .locals 1

    .line 109
    iget-object v0, p0, Lcom/mimikko/user/beans/UserInformation;->professionName:Ljava/lang/String;

    if-nez v0, :cond_0

    const-string v0, ""

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/mimikko/user/beans/UserInformation;->professionName:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_0
    return-object v0
.end method

.method public getRaceId()Ljava/lang/String;
    .locals 1

    .line 125
    iget-object v0, p0, Lcom/mimikko/user/beans/UserInformation;->raceId:Ljava/lang/String;

    if-nez v0, :cond_0

    const-string v0, ""

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/mimikko/user/beans/UserInformation;->raceId:Ljava/lang/String;

    :goto_0
    return-object v0
.end method

.method public getRaceName()Ljava/lang/String;
    .locals 1

    .line 90
    iget-object v0, p0, Lcom/mimikko/user/beans/UserInformation;->raceName:Ljava/lang/String;

    if-nez v0, :cond_0

    const-string v0, ""

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/mimikko/user/beans/UserInformation;->raceName:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_0
    return-object v0
.end method

.method public getRegion()Ljava/lang/String;
    .locals 1

    .line 181
    iget-object v0, p0, Lcom/mimikko/user/beans/UserInformation;->region:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "\u672a\u9009\u62e9"

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/mimikko/user/beans/UserInformation;->region:Ljava/lang/String;

    :goto_0
    return-object v0
.end method

.method public getSex()I
    .locals 1

    .line 173
    iget v0, p0, Lcom/mimikko/user/beans/UserInformation;->sex:I

    return v0
.end method

.method public getSignature()Ljava/lang/String;
    .locals 1

    .line 189
    iget-object v0, p0, Lcom/mimikko/user/beans/UserInformation;->signature:Ljava/lang/String;

    if-nez v0, :cond_0

    const-string v0, ""

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/mimikko/user/beans/UserInformation;->signature:Ljava/lang/String;

    :goto_0
    return-object v0
.end method

.method public getThemeColor()I
    .locals 1

    .line 221
    iget v0, p0, Lcom/mimikko/user/beans/UserInformation;->themeColor:I

    return v0
.end method

.method public getThemeTypeId()I
    .locals 1

    .line 270
    iget v0, p0, Lcom/mimikko/user/beans/UserInformation;->themeTypeId:I

    return v0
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

    .line 98
    iget-object v0, p0, Lcom/mimikko/user/beans/UserInformation;->titleList:Ljava/util/List;

    if-nez v0, :cond_0

    .line 99
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    return-object v0

    .line 101
    :cond_0
    iget-object v0, p0, Lcom/mimikko/user/beans/UserInformation;->titleList:Ljava/util/List;

    return-object v0
.end method

.method public getTransparency()I
    .locals 1

    .line 205
    iget v0, p0, Lcom/mimikko/user/beans/UserInformation;->transparency:I

    return v0
.end method

.method public getUIName()Ljava/lang/String;
    .locals 1

    .line 229
    iget-object v0, p0, Lcom/mimikko/user/beans/UserInformation;->UIName:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, ""

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/mimikko/user/beans/UserInformation;->UIName:Ljava/lang/String;

    :goto_0
    return-object v0
.end method

.method public getUserId()Ljava/lang/String;
    .locals 1

    .line 141
    iget-object v0, p0, Lcom/mimikko/user/beans/UserInformation;->userId:Ljava/lang/String;

    if-nez v0, :cond_0

    const-string v0, ""

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/mimikko/user/beans/UserInformation;->userId:Ljava/lang/String;

    :goto_0
    return-object v0
.end method

.method public getUserInformationId()Ljava/lang/String;
    .locals 1

    .line 117
    iget-object v0, p0, Lcom/mimikko/user/beans/UserInformation;->userInformationId:Ljava/lang/String;

    if-nez v0, :cond_0

    const-string v0, ""

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/mimikko/user/beans/UserInformation;->userInformationId:Ljava/lang/String;

    :goto_0
    return-object v0
.end method

.method public getUserName()Ljava/lang/String;
    .locals 1

    .line 82
    iget-object v0, p0, Lcom/mimikko/user/beans/UserInformation;->userName:Ljava/lang/String;

    if-nez v0, :cond_0

    const-string v0, ""

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/mimikko/user/beans/UserInformation;->userName:Ljava/lang/String;

    :goto_0
    return-object v0
.end method

.method public hashCode()I
    .locals 3

    const/16 v0, 0x19

    .line 360
    new-array v0, v0, [Ljava/lang/Object;

    iget-object v1, p0, Lcom/mimikko/user/beans/UserInformation;->userInformationId:Ljava/lang/String;

    const/4 v2, 0x0

    aput-object v1, v0, v2

    iget-object v1, p0, Lcom/mimikko/user/beans/UserInformation;->raceId:Ljava/lang/String;

    const/4 v2, 0x1

    aput-object v1, v0, v2

    iget-object v1, p0, Lcom/mimikko/user/beans/UserInformation;->professionId:Ljava/lang/String;

    const/4 v2, 0x2

    aput-object v1, v0, v2

    iget-object v1, p0, Lcom/mimikko/user/beans/UserInformation;->userId:Ljava/lang/String;

    const/4 v2, 0x3

    aput-object v1, v0, v2

    iget-object v1, p0, Lcom/mimikko/user/beans/UserInformation;->userName:Ljava/lang/String;

    const/4 v2, 0x4

    aput-object v1, v0, v2

    iget v1, p0, Lcom/mimikko/user/beans/UserInformation;->exp:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x5

    aput-object v1, v0, v2

    iget v1, p0, Lcom/mimikko/user/beans/UserInformation;->maxExp:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x6

    aput-object v1, v0, v2

    iget v1, p0, Lcom/mimikko/user/beans/UserInformation;->level:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x7

    aput-object v1, v0, v2

    iget v1, p0, Lcom/mimikko/user/beans/UserInformation;->coins:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/16 v2, 0x8

    aput-object v1, v0, v2

    iget-object v1, p0, Lcom/mimikko/user/beans/UserInformation;->birthday:Ljava/lang/String;

    const/16 v2, 0x9

    aput-object v1, v0, v2

    iget-object v1, p0, Lcom/mimikko/user/beans/UserInformation;->creationTime:Ljava/lang/String;

    const/16 v2, 0xa

    aput-object v1, v0, v2

    iget-object v1, p0, Lcom/mimikko/user/beans/UserInformation;->avatarUrl:Ljava/lang/String;

    const/16 v2, 0xb

    aput-object v1, v0, v2

    iget v1, p0, Lcom/mimikko/user/beans/UserInformation;->sex:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/16 v2, 0xc

    aput-object v1, v0, v2

    iget-object v1, p0, Lcom/mimikko/user/beans/UserInformation;->region:Ljava/lang/String;

    const/16 v2, 0xd

    aput-object v1, v0, v2

    iget-object v1, p0, Lcom/mimikko/user/beans/UserInformation;->signature:Ljava/lang/String;

    const/16 v2, 0xe

    aput-object v1, v0, v2

    iget-object v1, p0, Lcom/mimikko/user/beans/UserInformation;->backgroundUrl:Ljava/lang/String;

    const/16 v2, 0xf

    aput-object v1, v0, v2

    iget v1, p0, Lcom/mimikko/user/beans/UserInformation;->transparency:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/16 v2, 0x10

    aput-object v1, v0, v2

    iget v1, p0, Lcom/mimikko/user/beans/UserInformation;->fuzziness:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/16 v2, 0x11

    aput-object v1, v0, v2

    iget v1, p0, Lcom/mimikko/user/beans/UserInformation;->themeColor:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/16 v2, 0x12

    aput-object v1, v0, v2

    iget-boolean v1, p0, Lcom/mimikko/user/beans/UserInformation;->isUse:Z

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    const/16 v2, 0x13

    aput-object v1, v0, v2

    iget-object v1, p0, Lcom/mimikko/user/beans/UserInformation;->UIName:Ljava/lang/String;

    const/16 v2, 0x14

    aput-object v1, v0, v2

    iget v1, p0, Lcom/mimikko/user/beans/UserInformation;->identity:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/16 v2, 0x15

    aput-object v1, v0, v2

    iget-object v1, p0, Lcom/mimikko/user/beans/UserInformation;->raceName:Ljava/lang/String;

    const/16 v2, 0x16

    aput-object v1, v0, v2

    iget-object v1, p0, Lcom/mimikko/user/beans/UserInformation;->titleList:Ljava/util/List;

    const/16 v2, 0x17

    aput-object v1, v0, v2

    iget-object v1, p0, Lcom/mimikko/user/beans/UserInformation;->professionName:Ljava/lang/String;

    const/16 v2, 0x18

    aput-object v1, v0, v2

    invoke-static {v0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result v0

    return v0
.end method

.method public isUse()Z
    .locals 1

    .line 245
    iget-boolean v0, p0, Lcom/mimikko/user/beans/UserInformation;->isUse:Z

    return v0
.end method

.method public setAvatarUrl(Ljava/lang/String;)V
    .locals 0

    .line 169
    iput-object p1, p0, Lcom/mimikko/user/beans/UserInformation;->avatarUrl:Ljava/lang/String;

    return-void
.end method

.method public setBackgroundUrl(Ljava/lang/String;)V
    .locals 0

    .line 201
    iput-object p1, p0, Lcom/mimikko/user/beans/UserInformation;->backgroundUrl:Ljava/lang/String;

    return-void
.end method

.method public setBirthday(Ljava/lang/String;)V
    .locals 0

    .line 153
    iput-object p1, p0, Lcom/mimikko/user/beans/UserInformation;->birthday:Ljava/lang/String;

    return-void
.end method

.method public setCreationTime(Ljava/lang/String;)V
    .locals 0

    .line 161
    iput-object p1, p0, Lcom/mimikko/user/beans/UserInformation;->creationTime:Ljava/lang/String;

    return-void
.end method

.method public setFuzziness(I)V
    .locals 0

    .line 217
    iput p1, p0, Lcom/mimikko/user/beans/UserInformation;->fuzziness:I

    return-void
.end method

.method public setIdentity(I)V
    .locals 0

    .line 241
    iput p1, p0, Lcom/mimikko/user/beans/UserInformation;->identity:I

    return-void
.end method

.method public setProfessionId(Ljava/lang/String;)V
    .locals 0

    .line 137
    iput-object p1, p0, Lcom/mimikko/user/beans/UserInformation;->professionId:Ljava/lang/String;

    return-void
.end method

.method public setProfessionName(Ljava/lang/String;)V
    .locals 0

    .line 113
    iput-object p1, p0, Lcom/mimikko/user/beans/UserInformation;->professionName:Ljava/lang/String;

    return-void
.end method

.method public setRaceId(Ljava/lang/String;)V
    .locals 0

    .line 129
    iput-object p1, p0, Lcom/mimikko/user/beans/UserInformation;->raceId:Ljava/lang/String;

    return-void
.end method

.method public setRaceName(Ljava/lang/String;)V
    .locals 0

    .line 94
    iput-object p1, p0, Lcom/mimikko/user/beans/UserInformation;->raceName:Ljava/lang/String;

    return-void
.end method

.method public setRegion(Ljava/lang/String;)V
    .locals 0

    .line 185
    iput-object p1, p0, Lcom/mimikko/user/beans/UserInformation;->region:Ljava/lang/String;

    return-void
.end method

.method public setSex(I)V
    .locals 0

    .line 177
    iput p1, p0, Lcom/mimikko/user/beans/UserInformation;->sex:I

    return-void
.end method

.method public setSignature(Ljava/lang/String;)V
    .locals 0

    .line 193
    iput-object p1, p0, Lcom/mimikko/user/beans/UserInformation;->signature:Ljava/lang/String;

    return-void
.end method

.method public setThemeColor(I)V
    .locals 0

    .line 225
    iput p1, p0, Lcom/mimikko/user/beans/UserInformation;->themeColor:I

    return-void
.end method

.method public setThemeTypeId(I)V
    .locals 0

    .line 274
    iput p1, p0, Lcom/mimikko/user/beans/UserInformation;->themeTypeId:I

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

    .line 105
    iput-object p1, p0, Lcom/mimikko/user/beans/UserInformation;->titleList:Ljava/util/List;

    return-void
.end method

.method public setTransparency(I)V
    .locals 0

    .line 209
    iput p1, p0, Lcom/mimikko/user/beans/UserInformation;->transparency:I

    return-void
.end method

.method public setUIName(Ljava/lang/String;)V
    .locals 0

    .line 233
    iput-object p1, p0, Lcom/mimikko/user/beans/UserInformation;->UIName:Ljava/lang/String;

    return-void
.end method

.method public setUse(Z)V
    .locals 0

    .line 249
    iput-boolean p1, p0, Lcom/mimikko/user/beans/UserInformation;->isUse:Z

    return-void
.end method

.method public setUserId(Ljava/lang/String;)V
    .locals 0

    .line 145
    iput-object p1, p0, Lcom/mimikko/user/beans/UserInformation;->userId:Ljava/lang/String;

    return-void
.end method

.method public setUserInformationId(Ljava/lang/String;)V
    .locals 0

    .line 121
    iput-object p1, p0, Lcom/mimikko/user/beans/UserInformation;->userInformationId:Ljava/lang/String;

    return-void
.end method

.method public setUserName(Ljava/lang/String;)V
    .locals 0

    .line 86
    iput-object p1, p0, Lcom/mimikko/user/beans/UserInformation;->userName:Ljava/lang/String;

    return-void
.end method

.method public toJson()Ljava/lang/String;
    .locals 1

    .line 78
    new-instance v0, Lcom/google/gson/e;

    invoke-direct {v0}, Lcom/google/gson/e;-><init>()V

    invoke-virtual {v0, p0}, Lcom/google/gson/e;->W(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    .line 282
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "UserInformation{userInformationId=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/mimikko/user/beans/UserInformation;->userInformationId:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v1, 0x27

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v2, ", raceId=\'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/mimikko/user/beans/UserInformation;->raceId:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v2, ", professionId=\'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/mimikko/user/beans/UserInformation;->professionId:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v2, ", userId=\'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/mimikko/user/beans/UserInformation;->userId:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v2, ", userName=\'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/mimikko/user/beans/UserInformation;->userName:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v2, ", exp="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/mimikko/user/beans/UserInformation;->exp:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", maxExp="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/mimikko/user/beans/UserInformation;->maxExp:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", level="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/mimikko/user/beans/UserInformation;->level:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", coins="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/mimikko/user/beans/UserInformation;->coins:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", birthday=\'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/mimikko/user/beans/UserInformation;->birthday:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v2, ", creationTime=\'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/mimikko/user/beans/UserInformation;->creationTime:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v2, ", avatarUrl=\'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/mimikko/user/beans/UserInformation;->avatarUrl:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v2, ", sex="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/mimikko/user/beans/UserInformation;->sex:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", region=\'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/mimikko/user/beans/UserInformation;->region:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v2, ", signature=\'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/mimikko/user/beans/UserInformation;->signature:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v2, ", backgroundUrl=\'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/mimikko/user/beans/UserInformation;->backgroundUrl:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v2, ", transparency="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/mimikko/user/beans/UserInformation;->transparency:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", fuzziness="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/mimikko/user/beans/UserInformation;->fuzziness:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", themeColor="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/mimikko/user/beans/UserInformation;->themeColor:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", isUse="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v2, p0, Lcom/mimikko/user/beans/UserInformation;->isUse:Z

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, ", UIName=\'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/mimikko/user/beans/UserInformation;->UIName:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v2, ", identity="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/mimikko/user/beans/UserInformation;->identity:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", raceName=\'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/mimikko/user/beans/UserInformation;->raceName:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v2, ", titleList="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/mimikko/user/beans/UserInformation;->titleList:Ljava/util/List;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, ", professionName=\'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/mimikko/user/beans/UserInformation;->professionName:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const/16 v1, 0x7d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
