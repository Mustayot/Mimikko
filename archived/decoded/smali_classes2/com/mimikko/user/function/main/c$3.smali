.class Lcom/mimikko/user/function/main/c$3;
.super Lcom/mimikko/common/network/c;
.source "VipPageFragment.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mimikko/user/function/main/c;->aBp()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/mimikko/common/network/c<",
        "Lcom/mimikko/common/bean/c<",
        "Lcom/mimikko/user/beans/InvitationCode;",
        ">;>;"
    }
.end annotation


# instance fields
.field final synthetic drx:Lcom/mimikko/user/function/main/c;


# direct methods
.method constructor <init>(Lcom/mimikko/user/function/main/c;Landroid/content/Context;)V
    .locals 0

    .line 364
    iput-object p1, p0, Lcom/mimikko/user/function/main/c$3;->drx:Lcom/mimikko/user/function/main/c;

    invoke-direct {p0, p2}, Lcom/mimikko/common/network/c;-><init>(Landroid/content/Context;)V

    return-void
.end method


# virtual methods
.method public a(Lcom/mimikko/common/bean/c;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/mimikko/common/bean/c<",
            "Lcom/mimikko/user/beans/InvitationCode;",
            ">;)V"
        }
    .end annotation

    if-eqz p1, :cond_0

    .line 373
    iget-object v0, p0, Lcom/mimikko/user/function/main/c$3;->drx:Lcom/mimikko/user/function/main/c;

    invoke-virtual {p1}, Lcom/mimikko/common/bean/c;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/mimikko/user/beans/InvitationCode;

    invoke-static {v0, p1}, Lcom/mimikko/user/function/main/c;->a(Lcom/mimikko/user/function/main/c;Lcom/mimikko/user/beans/InvitationCode;)V

    .line 374
    iget-object p1, p0, Lcom/mimikko/user/function/main/c$3;->drx:Lcom/mimikko/user/function/main/c;

    invoke-static {p1}, Lcom/mimikko/user/function/main/c;->b(Lcom/mimikko/user/function/main/c;)Lcom/mimikko/user/beans/UserVipInfo;

    move-result-object p1

    iget v0, p1, Lcom/mimikko/user/beans/UserVipInfo;->invitationCodeCount:I

    add-int/lit8 v0, v0, -0x1

    iput v0, p1, Lcom/mimikko/user/beans/UserVipInfo;->invitationCodeCount:I

    .line 375
    invoke-static {}, Ldef/bma;->aCU()Ldef/bma;

    move-result-object p1

    iget-object v0, p0, Lcom/mimikko/user/function/main/c$3;->drx:Lcom/mimikko/user/function/main/c;

    invoke-static {v0}, Lcom/mimikko/user/function/main/c;->b(Lcom/mimikko/user/function/main/c;)Lcom/mimikko/user/beans/UserVipInfo;

    move-result-object v0

    invoke-virtual {p1, v0}, Ldef/bma;->a(Lcom/mimikko/user/beans/UserVipInfo;)Z

    .line 376
    iget-object p1, p0, Lcom/mimikko/user/function/main/c$3;->drx:Lcom/mimikko/user/function/main/c;

    invoke-static {p1}, Lcom/mimikko/user/function/main/c;->k(Lcom/mimikko/user/function/main/c;)V

    :cond_0
    return-void
.end method

.method public cE(Z)V
    .locals 1

    .line 382
    iget-object p1, p0, Lcom/mimikko/user/function/main/c$3;->drx:Lcom/mimikko/user/function/main/c;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/mimikko/user/function/main/c;->b(Lcom/mimikko/user/function/main/c;Z)Z

    return-void
.end method

.method public onStart()V
    .locals 2

    .line 367
    iget-object v0, p0, Lcom/mimikko/user/function/main/c$3;->drx:Lcom/mimikko/user/function/main/c;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/mimikko/user/function/main/c;->b(Lcom/mimikko/user/function/main/c;Z)Z

    return-void
.end method

.method public synthetic onSuccess(Ljava/lang/Object;)V
    .locals 0

    .line 364
    check-cast p1, Lcom/mimikko/common/bean/c;

    invoke-virtual {p0, p1}, Lcom/mimikko/user/function/main/c$3;->a(Lcom/mimikko/common/bean/c;)V

    return-void
.end method
