.class public Lcom/mimikko/user/function/skin/d;
.super Ldef/big;
.source "SelectedSkinPresenter.java"

# interfaces
.implements Lcom/mimikko/user/function/skin/c$a;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ldef/big<",
        "Lcom/mimikko/user/function/skin/c$b;",
        ">;",
        "Lcom/mimikko/user/function/skin/c$a;"
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 22
    invoke-direct {p0}, Ldef/big;-><init>()V

    return-void
.end method

.method public static synthetic lambda$0YYRITuj2seqybXh40jdkvTlPZE(Lcom/mimikko/user/function/skin/d;Landroid/content/Context;Z)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/mimikko/user/function/skin/d;->q(Landroid/content/Context;Z)V

    return-void
.end method

.method private synthetic q(Landroid/content/Context;Z)V
    .locals 0

    if-eqz p2, :cond_0

    .line 38
    sget p2, Lcom/mimikko/user/b$q;->msg_change_skin_success:I

    goto :goto_0

    :cond_0
    sget p2, Lcom/mimikko/user/b$q;->msg_change_skin_fail:I

    :goto_0
    invoke-virtual {p1, p2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Ldef/bht;->ad(Landroid/content/Context;Ljava/lang/String;)V

    .line 41
    invoke-static {}, Ldef/bja;->auY()Ldef/bja;

    move-result-object p1

    iget-object p2, p0, Lcom/mimikko/user/function/skin/d;->cWJ:Ldef/bij;

    check-cast p2, Lcom/mimikko/user/function/skin/c$b;

    invoke-interface {p2}, Lcom/mimikko/user/function/skin/c$b;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-virtual {p1, p2}, Ldef/bja;->gz(Landroid/content/Context;)V

    .line 42
    iget-object p1, p0, Lcom/mimikko/user/function/skin/d;->cWJ:Ldef/bij;

    check-cast p1, Lcom/mimikko/user/function/skin/c$b;

    invoke-interface {p1}, Lcom/mimikko/user/function/skin/c$b;->aCa()V

    .line 43
    invoke-static {}, Ldef/bjl;->avl()Ldef/bjl;

    move-result-object p1

    invoke-virtual {p1}, Ldef/bjl;->avm()V

    return-void
.end method


# virtual methods
.method public aBX()V
    .locals 2

    .line 27
    invoke-static {}, Ldef/bja;->auY()Ldef/bja;

    move-result-object v0

    invoke-virtual {v0}, Ldef/bja;->avd()Z

    move-result v0

    .line 28
    iget-object v1, p0, Lcom/mimikko/user/function/skin/d;->cWJ:Ldef/bij;

    check-cast v1, Lcom/mimikko/user/function/skin/c$b;

    invoke-interface {v1, v0}, Lcom/mimikko/user/function/skin/c$b;->fA(Z)V

    return-void
.end method

.method public aCc()V
    .locals 4

    .line 34
    iget-object v0, p0, Lcom/mimikko/user/function/skin/d;->cWJ:Ldef/bij;

    check-cast v0, Lcom/mimikko/user/function/skin/c$b;

    invoke-interface {v0}, Lcom/mimikko/user/function/skin/c$b;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    .line 35
    invoke-static {}, Ldef/bma;->aCU()Ldef/bma;

    move-result-object v1

    invoke-virtual {v1}, Ldef/bma;->Xq()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 36
    iget-object v1, p0, Lcom/mimikko/user/function/skin/d;->cWJ:Ldef/bij;

    check-cast v1, Lcom/mimikko/user/function/skin/c$b;

    invoke-interface {v1}, Lcom/mimikko/user/function/skin/c$b;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lcom/mimikko/user/theme/a;->hl(Landroid/content/Context;)Lcom/mimikko/user/theme/ThemeInfo;

    move-result-object v1

    .line 37
    iget-object v2, p0, Lcom/mimikko/user/function/skin/d;->cWJ:Ldef/bij;

    check-cast v2, Lcom/mimikko/user/function/skin/c$b;

    invoke-interface {v2}, Lcom/mimikko/user/function/skin/c$b;->getContext()Landroid/content/Context;

    move-result-object v2

    new-instance v3, Lcom/mimikko/user/function/skin/-$$Lambda$d$0YYRITuj2seqybXh40jdkvTlPZE;

    invoke-direct {v3, p0, v0}, Lcom/mimikko/user/function/skin/-$$Lambda$d$0YYRITuj2seqybXh40jdkvTlPZE;-><init>(Lcom/mimikko/user/function/skin/d;Landroid/content/Context;)V

    invoke-static {v2, v1, v3}, Lcom/mimikko/user/theme/a;->a(Landroid/content/Context;Lcom/mimikko/user/theme/ThemeInfo;Lcom/mimikko/user/theme/a$a;)V

    goto :goto_0

    .line 46
    :cond_0
    invoke-static {}, Ldef/bja;->auY()Ldef/bja;

    move-result-object v0

    iget-object v1, p0, Lcom/mimikko/user/function/skin/d;->cWJ:Ldef/bij;

    check-cast v1, Lcom/mimikko/user/function/skin/c$b;

    invoke-interface {v1}, Lcom/mimikko/user/function/skin/c$b;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v0, v1}, Ldef/bja;->gz(Landroid/content/Context;)V

    .line 47
    iget-object v0, p0, Lcom/mimikko/user/function/skin/d;->cWJ:Ldef/bij;

    check-cast v0, Lcom/mimikko/user/function/skin/c$b;

    invoke-interface {v0}, Lcom/mimikko/user/function/skin/c$b;->aCa()V

    .line 48
    invoke-static {}, Ldef/bjl;->avl()Ldef/bjl;

    move-result-object v0

    invoke-virtual {v0}, Ldef/bjl;->avm()V

    :goto_0
    return-void
.end method
