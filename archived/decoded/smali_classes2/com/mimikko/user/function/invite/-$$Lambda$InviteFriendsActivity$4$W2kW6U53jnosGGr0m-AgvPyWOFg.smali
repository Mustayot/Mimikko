.class public final synthetic Lcom/mimikko/user/function/invite/-$$Lambda$InviteFriendsActivity$4$W2kW6U53jnosGGr0m-AgvPyWOFg;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Ldef/jr;


# instance fields
.field private final synthetic f$0:Lcom/mimikko/user/beans/InviteExchangeItem;


# direct methods
.method public synthetic constructor <init>(Lcom/mimikko/user/beans/InviteExchangeItem;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/mimikko/user/function/invite/-$$Lambda$InviteFriendsActivity$4$W2kW6U53jnosGGr0m-AgvPyWOFg;->f$0:Lcom/mimikko/user/beans/InviteExchangeItem;

    return-void
.end method


# virtual methods
.method public final test(Ljava/lang/Object;)Z
    .locals 1

    iget-object v0, p0, Lcom/mimikko/user/function/invite/-$$Lambda$InviteFriendsActivity$4$W2kW6U53jnosGGr0m-AgvPyWOFg;->f$0:Lcom/mimikko/user/beans/InviteExchangeItem;

    check-cast p1, Ljava/lang/String;

    invoke-static {v0, p1}, Lcom/mimikko/user/function/invite/InviteFriendsActivity$4;->lambda$W2kW6U53jnosGGr0m-AgvPyWOFg(Lcom/mimikko/user/beans/InviteExchangeItem;Ljava/lang/String;)Z

    move-result p1

    return p1
.end method
