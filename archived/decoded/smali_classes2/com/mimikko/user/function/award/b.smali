.class public Lcom/mimikko/user/function/award/b;
.super Ldef/big;
.source "MyAwardPresenter.java"

# interfaces
.implements Lcom/mimikko/user/function/award/a$b;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ldef/big<",
        "Lcom/mimikko/user/function/award/a$a;",
        ">;",
        "Lcom/mimikko/user/function/award/a$b;"
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "MyAwardPresenter"


# instance fields
.field private dmn:Ldef/blo;

.field private dmo:Lcom/mimikko/user/function/award/d;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 22
    invoke-direct {p0}, Ldef/big;-><init>()V

    return-void
.end method

.method static synthetic a(Lcom/mimikko/user/function/award/b;Lcom/mimikko/user/function/award/d;)Lcom/mimikko/user/function/award/d;
    .locals 0

    .line 22
    iput-object p1, p0, Lcom/mimikko/user/function/award/b;->dmo:Lcom/mimikko/user/function/award/d;

    return-object p1
.end method

.method static synthetic a(Lcom/mimikko/user/function/award/b;)Ldef/bij;
    .locals 0

    .line 22
    iget-object p0, p0, Lcom/mimikko/user/function/award/b;->cWJ:Ldef/bij;

    return-object p0
.end method

.method private azy()V
    .locals 7

    .line 120
    new-instance v0, Lcom/mimikko/user/function/award/d;

    invoke-direct {v0}, Lcom/mimikko/user/function/award/d;-><init>()V

    iput-object v0, p0, Lcom/mimikko/user/function/award/b;->dmo:Lcom/mimikko/user/function/award/d;

    .line 121
    iget-object v0, p0, Lcom/mimikko/user/function/award/b;->dmo:Lcom/mimikko/user/function/award/d;

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, v0, Lcom/mimikko/user/function/award/d;->dmw:Ljava/util/List;

    .line 122
    iget-object v0, p0, Lcom/mimikko/user/function/award/b;->dmo:Lcom/mimikko/user/function/award/d;

    const/16 v1, 0x1f4

    iput v1, v0, Lcom/mimikko/user/function/award/d;->dmu:I

    .line 123
    iget-object v0, p0, Lcom/mimikko/user/function/award/b;->dmo:Lcom/mimikko/user/function/award/d;

    iget-object v0, v0, Lcom/mimikko/user/function/award/d;->dmw:Ljava/util/List;

    new-instance v2, Lcom/mimikko/user/function/award/e;

    const-string v3, "\u9996\u6b21\u5145\u503c"

    const/4 v4, 0x1

    const/4 v5, 0x0

    invoke-direct {v2, v3, v4, v5}, Lcom/mimikko/user/function/award/e;-><init>(Ljava/lang/String;IZ)V

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 124
    iget-object v0, p0, Lcom/mimikko/user/function/award/b;->dmo:Lcom/mimikko/user/function/award/d;

    iget-object v0, v0, Lcom/mimikko/user/function/award/d;->dmw:Ljava/util/List;

    new-instance v2, Lcom/mimikko/user/function/award/e;

    const-string v3, "100\u8d21\u732e\u503c"

    const/16 v6, 0x64

    invoke-direct {v2, v3, v6, v5}, Lcom/mimikko/user/function/award/e;-><init>(Ljava/lang/String;IZ)V

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 125
    iget-object v0, p0, Lcom/mimikko/user/function/award/b;->dmo:Lcom/mimikko/user/function/award/d;

    iget-object v0, v0, Lcom/mimikko/user/function/award/d;->dmw:Ljava/util/List;

    new-instance v2, Lcom/mimikko/user/function/award/e;

    const-string v3, "200\u8d21\u732e\u503c"

    const/16 v6, 0xc8

    invoke-direct {v2, v3, v6, v4}, Lcom/mimikko/user/function/award/e;-><init>(Ljava/lang/String;IZ)V

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 126
    iget-object v0, p0, Lcom/mimikko/user/function/award/b;->dmo:Lcom/mimikko/user/function/award/d;

    iget-object v0, v0, Lcom/mimikko/user/function/award/d;->dmw:Ljava/util/List;

    new-instance v2, Lcom/mimikko/user/function/award/e;

    const-string v3, "300\u8d21\u732e\u503c"

    const/16 v4, 0x12c

    invoke-direct {v2, v3, v4, v5}, Lcom/mimikko/user/function/award/e;-><init>(Ljava/lang/String;IZ)V

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 127
    iget-object v0, p0, Lcom/mimikko/user/function/award/b;->dmo:Lcom/mimikko/user/function/award/d;

    iget-object v0, v0, Lcom/mimikko/user/function/award/d;->dmw:Ljava/util/List;

    new-instance v2, Lcom/mimikko/user/function/award/e;

    const-string v3, "400\u8d21\u732e\u503c"

    const/16 v4, 0x190

    invoke-direct {v2, v3, v4, v5}, Lcom/mimikko/user/function/award/e;-><init>(Ljava/lang/String;IZ)V

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 128
    iget-object v0, p0, Lcom/mimikko/user/function/award/b;->dmo:Lcom/mimikko/user/function/award/d;

    iget-object v0, v0, Lcom/mimikko/user/function/award/d;->dmw:Ljava/util/List;

    new-instance v2, Lcom/mimikko/user/function/award/e;

    const-string v3, "500\u8d21\u732e\u503c"

    invoke-direct {v2, v3, v1, v5}, Lcom/mimikko/user/function/award/e;-><init>(Ljava/lang/String;IZ)V

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 129
    iget-object v0, p0, Lcom/mimikko/user/function/award/b;->dmo:Lcom/mimikko/user/function/award/d;

    iget-object v0, v0, Lcom/mimikko/user/function/award/d;->dmw:Ljava/util/List;

    new-instance v1, Lcom/mimikko/user/function/award/e;

    const-string v2, "600\u8d21\u732e\u503c"

    const/16 v3, 0x258

    invoke-direct {v1, v2, v3, v5}, Lcom/mimikko/user/function/award/e;-><init>(Ljava/lang/String;IZ)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 130
    iget-object v0, p0, Lcom/mimikko/user/function/award/b;->dmo:Lcom/mimikko/user/function/award/d;

    iget-object v0, v0, Lcom/mimikko/user/function/award/d;->dmw:Ljava/util/List;

    new-instance v1, Lcom/mimikko/user/function/award/e;

    const-string v2, "700\u8d21\u732e\u503c"

    const/16 v3, 0x2bc

    invoke-direct {v1, v2, v3, v5}, Lcom/mimikko/user/function/award/e;-><init>(Ljava/lang/String;IZ)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 131
    iget-object v0, p0, Lcom/mimikko/user/function/award/b;->dmo:Lcom/mimikko/user/function/award/d;

    iget-object v0, v0, Lcom/mimikko/user/function/award/d;->dmw:Ljava/util/List;

    new-instance v1, Lcom/mimikko/user/function/award/e;

    const-string v2, "800\u8d21\u732e\u503c"

    const/16 v3, 0x320

    invoke-direct {v1, v2, v3, v5}, Lcom/mimikko/user/function/award/e;-><init>(Ljava/lang/String;IZ)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 132
    iget-object v0, p0, Lcom/mimikko/user/function/award/b;->cWJ:Ldef/bij;

    check-cast v0, Lcom/mimikko/user/function/award/a$a;

    iget-object v1, p0, Lcom/mimikko/user/function/award/b;->dmo:Lcom/mimikko/user/function/award/d;

    invoke-interface {v0, v1}, Lcom/mimikko/user/function/award/a$a;->a(Lcom/mimikko/user/function/award/d;)V

    return-void
.end method

.method static synthetic b(Lcom/mimikko/user/function/award/b;)Ldef/bij;
    .locals 0

    .line 22
    iget-object p0, p0, Lcom/mimikko/user/function/award/b;->cWJ:Ldef/bij;

    return-object p0
.end method

.method static synthetic c(Lcom/mimikko/user/function/award/b;)Ldef/bij;
    .locals 0

    .line 22
    iget-object p0, p0, Lcom/mimikko/user/function/award/b;->cWJ:Ldef/bij;

    return-object p0
.end method

.method static synthetic d(Lcom/mimikko/user/function/award/b;)Ldef/bij;
    .locals 0

    .line 22
    iget-object p0, p0, Lcom/mimikko/user/function/award/b;->cWJ:Ldef/bij;

    return-object p0
.end method

.method static synthetic e(Lcom/mimikko/user/function/award/b;)Ldef/bij;
    .locals 0

    .line 22
    iget-object p0, p0, Lcom/mimikko/user/function/award/b;->cWJ:Ldef/bij;

    return-object p0
.end method

.method static synthetic f(Lcom/mimikko/user/function/award/b;)Ldef/bij;
    .locals 0

    .line 22
    iget-object p0, p0, Lcom/mimikko/user/function/award/b;->cWJ:Ldef/bij;

    return-object p0
.end method

.method static synthetic g(Lcom/mimikko/user/function/award/b;)Ldef/bij;
    .locals 0

    .line 22
    iget-object p0, p0, Lcom/mimikko/user/function/award/b;->cWJ:Ldef/bij;

    return-object p0
.end method

.method static synthetic h(Lcom/mimikko/user/function/award/b;)Ldef/bij;
    .locals 0

    .line 22
    iget-object p0, p0, Lcom/mimikko/user/function/award/b;->cWJ:Ldef/bij;

    return-object p0
.end method


# virtual methods
.method public a(Lcom/mimikko/user/function/award/a$a;)V
    .locals 1

    .line 31
    invoke-super {p0, p1}, Ldef/big;->a(Ldef/bij;)V

    .line 32
    invoke-interface {p1}, Lcom/mimikko/user/function/award/a$a;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lcom/mimikko/common/network/a;->cl(Landroid/content/Context;)Lretrofit2/Retrofit;

    move-result-object p1

    const-class v0, Ldef/blo;

    invoke-virtual {p1, v0}, Lretrofit2/Retrofit;->create(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ldef/blo;

    iput-object p1, p0, Lcom/mimikko/user/function/award/b;->dmn:Ldef/blo;

    return-void
.end method

.method public bridge synthetic a(Ldef/bij;)V
    .locals 0

    .line 22
    check-cast p1, Lcom/mimikko/user/function/award/a$a;

    invoke-virtual {p0, p1}, Lcom/mimikko/user/function/award/b;->a(Lcom/mimikko/user/function/award/a$a;)V

    return-void
.end method

.method public synthetic ar(Ljava/lang/Object;)V
    .locals 0

    .line 22
    check-cast p1, Lcom/mimikko/user/function/award/a$a;

    invoke-virtual {p0, p1}, Lcom/mimikko/user/function/award/b;->a(Lcom/mimikko/user/function/award/a$a;)V

    return-void
.end method

.method public asy()V
    .locals 3

    .line 38
    iget-object v0, p0, Lcom/mimikko/user/function/award/b;->dmn:Ldef/blo;

    invoke-interface {v0}, Ldef/blo;->aCF()Lio/reactivex/Observable;

    move-result-object v0

    new-instance v1, Lcom/mimikko/user/function/award/b$1;

    iget-object v2, p0, Lcom/mimikko/user/function/award/b;->cWJ:Ldef/bij;

    check-cast v2, Lcom/mimikko/user/function/award/a$a;

    invoke-interface {v2}, Lcom/mimikko/user/function/award/a$a;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-direct {v1, p0, v2}, Lcom/mimikko/user/function/award/b$1;-><init>(Lcom/mimikko/user/function/award/b;Landroid/content/Context;)V

    iget-object v2, p0, Lcom/mimikko/user/function/award/b;->cWJ:Ldef/bij;

    check-cast v2, Lcom/mimikko/user/function/award/a$a;

    .line 60
    invoke-interface {v2}, Lcom/mimikko/user/function/award/a$a;->agL()Ldef/bnu;

    move-result-object v2

    .line 38
    invoke-static {v0, v1, v2}, Lcom/mimikko/common/network/a;->a(Lio/reactivex/Observable;Lio/reactivex/Observer;Ldef/bnu;)V

    return-void
.end method

.method public kn(Ljava/lang/String;)V
    .locals 3
    .param p1    # Ljava/lang/String;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "CheckResult"
        }
    .end annotation

    .line 89
    iget-object v0, p0, Lcom/mimikko/user/function/award/b;->dmn:Ldef/blo;

    invoke-interface {v0, p1}, Ldef/blo;->lw(Ljava/lang/String;)Lio/reactivex/Observable;

    move-result-object v0

    new-instance v1, Lcom/mimikko/user/function/award/b$2;

    iget-object v2, p0, Lcom/mimikko/user/function/award/b;->cWJ:Ldef/bij;

    check-cast v2, Lcom/mimikko/user/function/award/a$a;

    .line 90
    invoke-interface {v2}, Lcom/mimikko/user/function/award/a$a;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-direct {v1, p0, v2, p1}, Lcom/mimikko/user/function/award/b$2;-><init>(Lcom/mimikko/user/function/award/b;Landroid/content/Context;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/mimikko/user/function/award/b;->cWJ:Ldef/bij;

    check-cast p1, Lcom/mimikko/user/function/award/a$a;

    .line 114
    invoke-interface {p1}, Lcom/mimikko/user/function/award/a$a;->agL()Ldef/bnu;

    move-result-object p1

    .line 89
    invoke-static {v0, v1, p1}, Lcom/mimikko/common/network/a;->a(Lio/reactivex/Observable;Lio/reactivex/Observer;Ldef/bnu;)V

    return-void
.end method

.method public oS(I)V
    .locals 4

    if-ltz p1, :cond_3

    .line 65
    iget-object v0, p0, Lcom/mimikko/user/function/award/b;->dmo:Lcom/mimikko/user/function/award/d;

    iget-object v0, v0, Lcom/mimikko/user/function/award/d;->dmw:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ge p1, v0, :cond_3

    .line 66
    iget-object v0, p0, Lcom/mimikko/user/function/award/b;->dmo:Lcom/mimikko/user/function/award/d;

    iget-object v0, v0, Lcom/mimikko/user/function/award/d;->dmw:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/mimikko/user/function/award/e;

    .line 67
    iget-object v0, p0, Lcom/mimikko/user/function/award/b;->dmo:Lcom/mimikko/user/function/award/d;

    iget v0, v0, Lcom/mimikko/user/function/award/d;->dmu:I

    iget v1, p1, Lcom/mimikko/user/function/award/e;->progress:I

    sub-int/2addr v0, v1

    if-ltz v0, :cond_2

    .line 69
    iget-boolean v0, p1, Lcom/mimikko/user/function/award/e;->exchanged:Z

    if-eqz v0, :cond_0

    .line 70
    iget-object p1, p0, Lcom/mimikko/user/function/award/b;->cWJ:Ldef/bij;

    check-cast p1, Lcom/mimikko/user/function/award/a$a;

    const-string v0, "\u9601\u4e0b,\u60a8\u5df2\u7ecf\u5151\u6362\u8fc7\u5462~"

    invoke-interface {p1, v0}, Lcom/mimikko/user/function/award/a$a;->fB(Ljava/lang/String;)V

    goto :goto_0

    .line 72
    :cond_0
    iget-boolean v0, p1, Lcom/mimikko/user/function/award/e;->exchangeable:Z

    if-nez v0, :cond_1

    .line 73
    iget-object v0, p0, Lcom/mimikko/user/function/award/b;->cWJ:Ldef/bij;

    check-cast v0, Lcom/mimikko/user/function/award/a$a;

    iget-object p1, p1, Lcom/mimikko/user/function/award/e;->summary:Ljava/lang/String;

    invoke-interface {v0, p1}, Lcom/mimikko/user/function/award/a$a;->km(Ljava/lang/String;)V

    goto :goto_0

    .line 75
    :cond_1
    iget-object v0, p0, Lcom/mimikko/user/function/award/b;->cWJ:Ldef/bij;

    check-cast v0, Lcom/mimikko/user/function/award/a$a;

    iget-object v1, p1, Lcom/mimikko/user/function/award/e;->dmy:Ljava/lang/String;

    const-string v2, ",\n"

    iget-object v3, p1, Lcom/mimikko/user/function/award/e;->dmz:[Ljava/lang/String;

    .line 76
    invoke-static {v2, v3}, Landroid/text/TextUtils;->join(Ljava/lang/CharSequence;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    iget-object p1, p1, Lcom/mimikko/user/function/award/e;->cover:Ljava/lang/String;

    .line 75
    invoke-interface {v0, v1, v2, p1}, Lcom/mimikko/user/function/award/a$a;->g(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 80
    :cond_2
    iget-object v1, p0, Lcom/mimikko/user/function/award/b;->cWJ:Ldef/bij;

    check-cast v1, Lcom/mimikko/user/function/award/a$a;

    const-string v2, ",\n"

    iget-object v3, p1, Lcom/mimikko/user/function/award/e;->dmz:[Ljava/lang/String;

    invoke-static {v2, v3}, Landroid/text/TextUtils;->join(Ljava/lang/CharSequence;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    neg-int v0, v0

    iget-object p1, p1, Lcom/mimikko/user/function/award/e;->cover:Ljava/lang/String;

    invoke-interface {v1, v2, v0, p1}, Lcom/mimikko/user/function/award/a$a;->b(Ljava/lang/String;ILjava/lang/String;)V

    :cond_3
    :goto_0
    return-void
.end method
