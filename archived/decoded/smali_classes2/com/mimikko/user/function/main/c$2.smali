.class Lcom/mimikko/user/function/main/c$2;
.super Lcom/mimikko/common/network/c;
.source "VipPageFragment.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mimikko/user/function/main/c;->aBo()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/mimikko/common/network/c<",
        "Lcom/mimikko/common/bean/c<",
        "Ljava/lang/Boolean;",
        ">;>;"
    }
.end annotation


# instance fields
.field final synthetic drx:Lcom/mimikko/user/function/main/c;


# direct methods
.method constructor <init>(Lcom/mimikko/user/function/main/c;)V
    .locals 0

    .line 332
    iput-object p1, p0, Lcom/mimikko/user/function/main/c$2;->drx:Lcom/mimikko/user/function/main/c;

    invoke-direct {p0}, Lcom/mimikko/common/network/c;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Lcom/mimikko/common/bean/c;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/mimikko/common/bean/c<",
            "Ljava/lang/Boolean;",
            ">;)V"
        }
    .end annotation

    .line 335
    iget-object v0, p0, Lcom/mimikko/user/function/main/c$2;->drx:Lcom/mimikko/user/function/main/c;

    invoke-static {v0}, Lcom/mimikko/user/function/main/c;->g(Lcom/mimikko/user/function/main/c;)Landroid/content/Context;

    move-result-object v0

    invoke-virtual {p1}, Lcom/mimikko/common/bean/c;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    if-eqz v1, :cond_0

    const-string v1, "\u5347\u7ea7\u6210\u529f~"

    goto :goto_0

    :cond_0
    const-string v1, "\u5347\u7ea7\u5931\u8d25~"

    :goto_0
    invoke-static {v0, v1}, Ldef/bht;->a(Landroid/content/Context;Ljava/lang/CharSequence;)V

    .line 336
    iget-object v0, p0, Lcom/mimikko/user/function/main/c$2;->drx:Lcom/mimikko/user/function/main/c;

    invoke-static {v0}, Lcom/mimikko/user/function/main/c;->h(Lcom/mimikko/user/function/main/c;)Z

    move-result v0

    if-eqz v0, :cond_1

    return-void

    .line 339
    :cond_1
    invoke-virtual {p1}, Lcom/mimikko/common/bean/c;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-eqz p1, :cond_2

    .line 340
    iget-object p1, p0, Lcom/mimikko/user/function/main/c$2;->drx:Lcom/mimikko/user/function/main/c;

    const/4 v0, 0x1

    invoke-static {p1, v0}, Lcom/mimikko/user/function/main/c;->a(Lcom/mimikko/user/function/main/c;Z)Z

    .line 341
    iget-object p1, p0, Lcom/mimikko/user/function/main/c$2;->drx:Lcom/mimikko/user/function/main/c;

    invoke-static {p1}, Lcom/mimikko/user/function/main/c;->i(Lcom/mimikko/user/function/main/c;)V

    .line 342
    iget-object p1, p0, Lcom/mimikko/user/function/main/c$2;->drx:Lcom/mimikko/user/function/main/c;

    iget-object p1, p1, Lcom/mimikko/user/function/main/c;->dqQ:Lcom/mimikko/user/function/main/b$a;

    invoke-interface {p1, v0}, Lcom/mimikko/user/function/main/b$a;->fx(Z)V

    .line 343
    iget-object p1, p0, Lcom/mimikko/user/function/main/c$2;->drx:Lcom/mimikko/user/function/main/c;

    invoke-static {p1}, Lcom/mimikko/user/function/main/c;->j(Lcom/mimikko/user/function/main/c;)Lcom/mimikko/user/function/main/view/VipPrivilegeLayout;

    move-result-object p1

    invoke-virtual {p1}, Lcom/mimikko/user/function/main/view/VipPrivilegeLayout;->aBz()V

    goto :goto_1

    .line 345
    :cond_2
    iget-object p1, p0, Lcom/mimikko/user/function/main/c$2;->drx:Lcom/mimikko/user/function/main/c;

    invoke-static {p1}, Lcom/mimikko/user/function/main/c;->c(Lcom/mimikko/user/function/main/c;)V

    :goto_1
    return-void
.end method

.method public cE(Z)V
    .locals 0

    .line 351
    invoke-super {p0, p1}, Lcom/mimikko/common/network/c;->cE(Z)V

    if-nez p1, :cond_0

    .line 353
    iget-object p1, p0, Lcom/mimikko/user/function/main/c$2;->drx:Lcom/mimikko/user/function/main/c;

    invoke-static {p1}, Lcom/mimikko/user/function/main/c;->c(Lcom/mimikko/user/function/main/c;)V

    :cond_0
    return-void
.end method

.method public synthetic onSuccess(Ljava/lang/Object;)V
    .locals 0

    .line 332
    check-cast p1, Lcom/mimikko/common/bean/c;

    invoke-virtual {p0, p1}, Lcom/mimikko/user/function/main/c$2;->a(Lcom/mimikko/common/bean/c;)V

    return-void
.end method
