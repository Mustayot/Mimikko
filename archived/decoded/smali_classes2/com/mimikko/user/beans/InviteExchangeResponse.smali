.class public Lcom/mimikko/user/beans/InviteExchangeResponse;
.super Ljava/lang/Object;
.source "InviteExchangeResponse.java"


# instance fields
.field isSuccessful:Z
    .annotation runtime Ldef/zt;
        value = "IsSuccess"
    .end annotation
.end field

.field message:Ljava/lang/String;
    .annotation runtime Ldef/zt;
        value = "Message"
    .end annotation
.end field

.field userInvitationExchange:Lcom/mimikko/user/beans/UserInvitationExchange;
    .annotation runtime Ldef/zt;
        value = "UserInvitationExchange"
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getMessage()Ljava/lang/String;
    .locals 1

    .line 18
    iget-object v0, p0, Lcom/mimikko/user/beans/InviteExchangeResponse;->message:Ljava/lang/String;

    return-object v0
.end method

.method public getUserInvitationExchange()Lcom/mimikko/user/beans/UserInvitationExchange;
    .locals 1

    .line 20
    iget-object v0, p0, Lcom/mimikko/user/beans/InviteExchangeResponse;->userInvitationExchange:Lcom/mimikko/user/beans/UserInvitationExchange;

    return-object v0
.end method

.method public isSuccessful()Z
    .locals 1

    .line 19
    iget-boolean v0, p0, Lcom/mimikko/user/beans/InviteExchangeResponse;->isSuccessful:Z

    return v0
.end method
