.class public final Lcom/mimikko/mimikkoui/information_feature/function/news/b$a;
.super Ljava/lang/Object;
.source "BaseNewsFragment.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mimikko/mimikkoui/information_feature/function/news/b;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation

.annotation runtime Lkotlin/s;
    aMA = {
        0x1,
        0x1,
        0xd
    }
    aMB = {
        0x1,
        0x0,
        0x3
    }
    aMC = {
        "\u0000\u001c\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0002\n\u0002\u0010\u000e\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\u0008\u0086\u0003\u0018\u00002\u00020\u0001B\u0007\u0008\u0002\u00a2\u0006\u0002\u0010\u0002J\u0010\u0010\u0006\u001a\u00020\u00072\u0006\u0010\u0008\u001a\u00020\u0004H\u0007R\u000e\u0010\u0003\u001a\u00020\u0004X\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0005\u001a\u00020\u0004X\u0082T\u00a2\u0006\u0002\n\u0000\u00a8\u0006\t"
    }
    aMD = {
        "Lcom/mimikko/mimikkoui/information_feature/function/news/BaseNewsFragment$Companion;",
        "",
        "()V",
        "ARG_NEWS_TYPE",
        "",
        "TAG",
        "newCommonInstance",
        "Lcom/mimikko/mimikkoui/information_feature/function/news/BaseNewsFragment;",
        "newsType",
        "information_feature_release"
    }
    k = 0x1
.end annotation


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 131
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Ldef/bzf;)V
    .locals 0

    .line 131
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/information_feature/function/news/b$a;-><init>()V

    return-void
.end method


# virtual methods
.method public final gk(Ljava/lang/String;)Lcom/mimikko/mimikkoui/information_feature/function/news/b;
    .locals 3
    .param p1    # Ljava/lang/String;
        .annotation build Ldef/cka;
        .end annotation
    .end param
    .annotation runtime Ldef/bxc;
    .end annotation

    .annotation build Ldef/cka;
    .end annotation

    const-string v0, "newsType"

    invoke-static {p1, v0}, Ldef/bzs;->j(Ljava/lang/Object;Ljava/lang/String;)V

    .line 135
    new-instance v0, Lcom/mimikko/mimikkoui/information_feature/function/news/b;

    invoke-direct {v0}, Lcom/mimikko/mimikkoui/information_feature/function/news/b;-><init>()V

    .line 136
    new-instance v1, Landroid/os/Bundle;

    invoke-direct {v1}, Landroid/os/Bundle;-><init>()V

    const-string v2, "arg_news_type"

    .line 137
    invoke-virtual {v1, v2, p1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 136
    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/information_feature/function/news/b;->setArguments(Landroid/os/Bundle;)V

    return-object v0
.end method
