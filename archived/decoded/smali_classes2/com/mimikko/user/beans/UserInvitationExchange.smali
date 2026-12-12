.class public Lcom/mimikko/user/beans/UserInvitationExchange;
.super Ljava/lang/Object;
.source "UserInvitationExchange.java"


# instance fields
.field hasExchange:Z

.field invitationCount:I
    .annotation runtime Ldef/zt;
        value = "InvitationCount"
    .end annotation
.end field

.field invitationExchangeItems:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field invitationExchangeItemsToJson:Ljava/lang/String;
    .annotation runtime Ldef/zt;
        value = "InvitationExchangeItemsToJson"
    .end annotation
.end field

.field name:Ljava/lang/String;

.field userInvitationExchangeId:Ljava/lang/String;
    .annotation runtime Ldef/zt;
        value = "UserInvitationExchangeId"
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 35
    iput-boolean v0, p0, Lcom/mimikko/user/beans/UserInvitationExchange;->hasExchange:Z

    return-void
.end method


# virtual methods
.method public getInvitationCount()I
    .locals 1

    .line 27
    iget v0, p0, Lcom/mimikko/user/beans/UserInvitationExchange;->invitationCount:I

    return v0
.end method

.method public getInvitationExchangeItems()Ljava/util/List;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 30
    iget-object v0, p0, Lcom/mimikko/user/beans/UserInvitationExchange;->invitationExchangeItemsToJson:Ljava/lang/String;

    .line 31
    new-instance v0, Lcom/google/gson/e;

    invoke-direct {v0}, Lcom/google/gson/e;-><init>()V

    iget-object v1, p0, Lcom/mimikko/user/beans/UserInvitationExchange;->invitationExchangeItemsToJson:Ljava/lang/String;

    const-class v2, Ljava/util/List;

    invoke-virtual {v0, v1, v2}, Lcom/google/gson/e;->e(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    iput-object v0, p0, Lcom/mimikko/user/beans/UserInvitationExchange;->invitationExchangeItems:Ljava/util/List;

    .line 32
    iget-object v0, p0, Lcom/mimikko/user/beans/UserInvitationExchange;->invitationExchangeItems:Ljava/util/List;

    return-object v0
.end method

.method public getName()Ljava/lang/String;
    .locals 1

    .line 37
    iget-object v0, p0, Lcom/mimikko/user/beans/UserInvitationExchange;->name:Ljava/lang/String;

    return-object v0
.end method

.method public getUserInvitationExchangeId()Ljava/lang/String;
    .locals 1

    .line 23
    iget-object v0, p0, Lcom/mimikko/user/beans/UserInvitationExchange;->userInvitationExchangeId:Ljava/lang/String;

    return-object v0
.end method

.method public isHasExchange()Z
    .locals 1

    .line 40
    iget-boolean v0, p0, Lcom/mimikko/user/beans/UserInvitationExchange;->hasExchange:Z

    return v0
.end method

.method public setHasExchange(Z)V
    .locals 0

    .line 42
    iput-boolean p1, p0, Lcom/mimikko/user/beans/UserInvitationExchange;->hasExchange:Z

    return-void
.end method

.method public setInvitationCount(I)V
    .locals 0

    .line 26
    iput p1, p0, Lcom/mimikko/user/beans/UserInvitationExchange;->invitationCount:I

    return-void
.end method

.method public setName(Ljava/lang/String;)V
    .locals 0

    .line 38
    iput-object p1, p0, Lcom/mimikko/user/beans/UserInvitationExchange;->name:Ljava/lang/String;

    return-void
.end method

.method public setUserInvitationExchangeId(Ljava/lang/String;)V
    .locals 0

    .line 24
    iput-object p1, p0, Lcom/mimikko/user/beans/UserInvitationExchange;->userInvitationExchangeId:Ljava/lang/String;

    return-void
.end method
