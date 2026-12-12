.class public Lcom/mimikko/user/beans/InviteExchangeItem;
.super Ljava/lang/Object;
.source "InviteExchangeItem.java"


# instance fields
.field hasExchange:Z

.field name:Ljava/lang/String;
    .annotation runtime Ldef/zt;
        value = "Decription"
    .end annotation
.end field

.field needExchangeCount:I
    .annotation runtime Ldef/zt;
        value = "NeedInvitationCount"
    .end annotation
.end field

.field url:Ljava/lang/String;
    .annotation runtime Ldef/zt;
        value = "Url"
    .end annotation
.end field

.field userInvitationExchangeId:Ljava/lang/String;
    .annotation runtime Ldef/zt;
        value = "InvitationExchangeItemId"
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 12
    iput-boolean v0, p0, Lcom/mimikko/user/beans/InviteExchangeItem;->hasExchange:Z

    return-void
.end method


# virtual methods
.method public getName()Ljava/lang/String;
    .locals 1

    .line 21
    iget-object v0, p0, Lcom/mimikko/user/beans/InviteExchangeItem;->name:Ljava/lang/String;

    return-object v0
.end method

.method public getNeedExchangeCount()I
    .locals 1

    .line 32
    iget v0, p0, Lcom/mimikko/user/beans/InviteExchangeItem;->needExchangeCount:I

    return v0
.end method

.method public getUrl()Ljava/lang/String;
    .locals 1

    .line 30
    iget-object v0, p0, Lcom/mimikko/user/beans/InviteExchangeItem;->url:Ljava/lang/String;

    return-object v0
.end method

.method public getUserInvitationExchangeId()Ljava/lang/String;
    .locals 1

    .line 28
    iget-object v0, p0, Lcom/mimikko/user/beans/InviteExchangeItem;->userInvitationExchangeId:Ljava/lang/String;

    return-object v0
.end method

.method public isHasExchange()Z
    .locals 1

    .line 24
    iget-boolean v0, p0, Lcom/mimikko/user/beans/InviteExchangeItem;->hasExchange:Z

    return v0
.end method

.method public setHasExchange(Z)V
    .locals 0

    .line 26
    iput-boolean p1, p0, Lcom/mimikko/user/beans/InviteExchangeItem;->hasExchange:Z

    return-void
.end method

.method public setName(Ljava/lang/String;)V
    .locals 0

    .line 22
    iput-object p1, p0, Lcom/mimikko/user/beans/InviteExchangeItem;->name:Ljava/lang/String;

    return-void
.end method
