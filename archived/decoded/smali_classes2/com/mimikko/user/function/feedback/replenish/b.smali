.class public Lcom/mimikko/user/function/feedback/replenish/b;
.super Lcom/mimikko/user/function/feedback/edit/d;
.source "FeedbackRelenishPresenter.java"

# interfaces
.implements Lcom/mimikko/user/function/feedback/replenish/a$a;


# static fields
.field private static final TAG:Ljava/lang/String; = "FeedbackRelenishPresenter"


# instance fields
.field dpk:Lcom/mimikko/common/network/c;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/mimikko/common/network/c<",
            "Ljava/lang/Void;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 18
    invoke-direct {p0}, Lcom/mimikko/user/function/feedback/edit/d;-><init>()V

    return-void
.end method

.method static synthetic a(Lcom/mimikko/user/function/feedback/replenish/b;)Ldef/bij;
    .locals 0

    .line 18
    iget-object p0, p0, Lcom/mimikko/user/function/feedback/replenish/b;->cWJ:Ldef/bij;

    return-object p0
.end method

.method private aAv()V
    .locals 2

    .line 33
    new-instance v0, Lcom/mimikko/user/function/feedback/replenish/b$1;

    iget-object v1, p0, Lcom/mimikko/user/function/feedback/replenish/b;->cWJ:Ldef/bij;

    check-cast v1, Lcom/mimikko/user/function/feedback/edit/a$b;

    invoke-interface {v1}, Lcom/mimikko/user/function/feedback/edit/a$b;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Lcom/mimikko/user/function/feedback/replenish/b$1;-><init>(Lcom/mimikko/user/function/feedback/replenish/b;Landroid/content/Context;)V

    iput-object v0, p0, Lcom/mimikko/user/function/feedback/replenish/b;->dpk:Lcom/mimikko/common/network/c;

    return-void
.end method

.method static synthetic b(Lcom/mimikko/user/function/feedback/replenish/b;)Ldef/bij;
    .locals 0

    .line 18
    iget-object p0, p0, Lcom/mimikko/user/function/feedback/replenish/b;->cWJ:Ldef/bij;

    return-object p0
.end method

.method static synthetic c(Lcom/mimikko/user/function/feedback/replenish/b;)Ldef/bij;
    .locals 0

    .line 18
    iget-object p0, p0, Lcom/mimikko/user/function/feedback/replenish/b;->cWJ:Ldef/bij;

    return-object p0
.end method

.method private static synthetic l(Lcom/mimikko/user/function/feedback/edit/c;)Ljava/lang/String;
    .locals 0

    .line 74
    invoke-virtual {p0}, Lcom/mimikko/user/function/feedback/edit/c;->aAj()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic lambda$9RFMOXporgicfuPdHYWfHgz4gFg(Lcom/mimikko/user/function/feedback/edit/c;)Z
    .locals 0

    invoke-static {p0}, Lcom/mimikko/user/function/feedback/replenish/b;->n(Lcom/mimikko/user/function/feedback/edit/c;)Z

    move-result p0

    return p0
.end method

.method public static synthetic lambda$BFCsc4Z_twNFMO_wFGovyUc9IYE(Lcom/mimikko/user/function/feedback/edit/c;)Z
    .locals 0

    invoke-static {p0}, Lcom/mimikko/user/function/feedback/replenish/b;->m(Lcom/mimikko/user/function/feedback/edit/c;)Z

    move-result p0

    return p0
.end method

.method public static synthetic lambda$JvnSnGqKA11hiSt8Q19B266a5S8(Lcom/mimikko/user/function/feedback/edit/c;)Ljava/lang/String;
    .locals 0

    invoke-static {p0}, Lcom/mimikko/user/function/feedback/replenish/b;->l(Lcom/mimikko/user/function/feedback/edit/c;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static synthetic m(Lcom/mimikko/user/function/feedback/edit/c;)Z
    .locals 2

    .line 72
    invoke-virtual {p0}, Lcom/mimikko/user/function/feedback/edit/c;->getItemType()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    .line 73
    invoke-virtual {p0}, Lcom/mimikko/user/function/feedback/edit/c;->aAj()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p0

    if-nez p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return v1
.end method

.method private static synthetic n(Lcom/mimikko/user/function/feedback/edit/c;)Z
    .locals 2

    .line 58
    invoke-virtual {p0}, Lcom/mimikko/user/function/feedback/edit/c;->getItemType()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    invoke-virtual {p0}, Lcom/mimikko/user/function/feedback/edit/c;->aAg()Z

    move-result p0

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return v1
.end method


# virtual methods
.method public H(Ljava/lang/String;I)V
    .locals 4

    .line 52
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_3

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v1, 0xc

    if-ge v0, v1, :cond_0

    goto/16 :goto_0

    .line 57
    :cond_0
    iget-object v0, p0, Lcom/mimikko/user/function/feedback/replenish/b;->doO:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-static {v0}, Ldef/ib;->c(Ljava/lang/Iterable;)Ldef/ib;

    move-result-object v0

    sget-object v1, Lcom/mimikko/user/function/feedback/replenish/-$$Lambda$b$9RFMOXporgicfuPdHYWfHgz4gFg;->INSTANCE:Lcom/mimikko/user/function/feedback/replenish/-$$Lambda$b$9RFMOXporgicfuPdHYWfHgz4gFg;

    .line 58
    invoke-virtual {v0, v1}, Ldef/ib;->d(Ldef/jr;)Ldef/ib;

    move-result-object v0

    .line 59
    invoke-virtual {v0}, Ldef/ib;->vf()Ldef/hv;

    move-result-object v0

    .line 60
    invoke-virtual {v0}, Ldef/hv;->isPresent()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 63
    iget-object p1, p0, Lcom/mimikko/user/function/feedback/replenish/b;->cWJ:Ldef/bij;

    check-cast p1, Lcom/mimikko/user/function/feedback/edit/a$b;

    iget-object p2, p0, Lcom/mimikko/user/function/feedback/replenish/b;->cWJ:Ldef/bij;

    check-cast p2, Lcom/mimikko/user/function/feedback/edit/a$b;

    invoke-interface {p2}, Lcom/mimikko/user/function/feedback/edit/a$b;->getContext()Landroid/content/Context;

    move-result-object p2

    sget v0, Lcom/mimikko/user/b$q;->msg_feedback_not_request_annex:I

    invoke-virtual {p2, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p2

    invoke-interface {p1, p2}, Lcom/mimikko/user/function/feedback/edit/a$b;->fB(Ljava/lang/String;)V

    return-void

    .line 67
    :cond_1
    iget-object v0, p0, Lcom/mimikko/user/function/feedback/replenish/b;->cWJ:Ldef/bij;

    if-eqz v0, :cond_2

    .line 68
    iget-object v0, p0, Lcom/mimikko/user/function/feedback/replenish/b;->cWJ:Ldef/bij;

    check-cast v0, Lcom/mimikko/user/function/feedback/edit/a$b;

    invoke-interface {v0}, Lcom/mimikko/user/function/feedback/edit/a$b;->ach()V

    .line 71
    :cond_2
    iget-object v0, p0, Lcom/mimikko/user/function/feedback/replenish/b;->doO:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-static {v0}, Ldef/ib;->c(Ljava/lang/Iterable;)Ldef/ib;

    move-result-object v0

    sget-object v1, Lcom/mimikko/user/function/feedback/replenish/-$$Lambda$b$BFCsc4Z_twNFMO_wFGovyUc9IYE;->INSTANCE:Lcom/mimikko/user/function/feedback/replenish/-$$Lambda$b$BFCsc4Z_twNFMO_wFGovyUc9IYE;

    .line 72
    invoke-virtual {v0, v1}, Ldef/ib;->d(Ldef/jr;)Ldef/ib;

    move-result-object v0

    sget-object v1, Lcom/mimikko/user/function/feedback/replenish/-$$Lambda$b$JvnSnGqKA11hiSt8Q19B266a5S8;->INSTANCE:Lcom/mimikko/user/function/feedback/replenish/-$$Lambda$b$JvnSnGqKA11hiSt8Q19B266a5S8;

    .line 74
    invoke-virtual {v0, v1}, Ldef/ib;->j(Ldef/is;)Ldef/ib;

    move-result-object v0

    .line 75
    invoke-virtual {v0}, Ldef/ib;->ve()Ljava/util/List;

    move-result-object v0

    const-string v1, "FeedbackRelenishPresenter"

    .line 76
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, " requestRelenishSuggest issueId = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " content = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " files = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 77
    iget-object v1, p0, Lcom/mimikko/user/function/feedback/replenish/b;->dmn:Ldef/blo;

    invoke-interface {v1, v0, p1, p2}, Ldef/blo;->a(Ljava/util/List;Ljava/lang/String;I)Lio/reactivex/Observable;

    move-result-object p1

    iget-object p2, p0, Lcom/mimikko/user/function/feedback/replenish/b;->dpk:Lcom/mimikko/common/network/c;

    iget-object v0, p0, Lcom/mimikko/user/function/feedback/replenish/b;->cWJ:Ldef/bij;

    check-cast v0, Lcom/mimikko/user/function/feedback/edit/a$b;

    .line 79
    invoke-interface {v0}, Lcom/mimikko/user/function/feedback/edit/a$b;->agL()Ldef/bnu;

    move-result-object v0

    .line 77
    invoke-static {p1, p2, v0}, Lcom/mimikko/common/network/a;->a(Lio/reactivex/Observable;Lio/reactivex/Observer;Ldef/bnu;)V

    return-void

    .line 53
    :cond_3
    :goto_0
    iget-object p1, p0, Lcom/mimikko/user/function/feedback/replenish/b;->cWJ:Ldef/bij;

    check-cast p1, Lcom/mimikko/user/function/feedback/edit/a$b;

    iget-object p2, p0, Lcom/mimikko/user/function/feedback/replenish/b;->cWJ:Ldef/bij;

    check-cast p2, Lcom/mimikko/user/function/feedback/edit/a$b;

    invoke-interface {p2}, Lcom/mimikko/user/function/feedback/edit/a$b;->getContext()Landroid/content/Context;

    move-result-object p2

    sget v0, Lcom/mimikko/user/b$q;->msg_feedback_content:I

    invoke-virtual {p2, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p2

    invoke-interface {p1, p2}, Lcom/mimikko/user/function/feedback/edit/a$b;->fB(Ljava/lang/String;)V

    return-void
.end method

.method public ZQ()V
    .locals 0

    .line 25
    invoke-super {p0}, Lcom/mimikko/user/function/feedback/edit/d;->ZQ()V

    .line 27
    invoke-direct {p0}, Lcom/mimikko/user/function/feedback/replenish/b;->aAv()V

    return-void
.end method
