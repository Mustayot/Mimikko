.class public final Lcom/mimikko/mimikkoui/information_feature/function/news/NewsDetailActivity$b;
.super Ljava/lang/Object;
.source "NewsDetailActivity.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mimikko/mimikkoui/information_feature/function/news/NewsDetailActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "b"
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
        "\u0000&\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\u000e\n\u0000\u0018\u00002\u00020\u0001B\u000f\u0008\u0016\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0002\u0010\u0004B\u0005\u00a2\u0006\u0002\u0010\u0005J\u0012\u0010\u000c\u001a\u00020\r2\u0008\u0010\u000e\u001a\u0004\u0018\u00010\u000fH\u0007R\"\u0010\u0006\u001a\n\u0012\u0004\u0012\u00020\u0003\u0018\u00010\u0007X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0008\u0010\t\"\u0004\u0008\n\u0010\u000b\u00a8\u0006\u0010"
    }
    aMD = {
        "Lcom/mimikko/mimikkoui/information_feature/function/news/NewsDetailActivity$JsMethod;",
        "",
        "activity",
        "Lcom/mimikko/mimikkoui/information_feature/function/news/NewsDetailActivity;",
        "(Lcom/mimikko/mimikkoui/information_feature/function/news/NewsDetailActivity;)V",
        "()V",
        "mActivity",
        "Ljava/lang/ref/WeakReference;",
        "getMActivity",
        "()Ljava/lang/ref/WeakReference;",
        "setMActivity",
        "(Ljava/lang/ref/WeakReference;)V",
        "share",
        "",
        "jsonShareInfo",
        "",
        "information_feature_release"
    }
    k = 0x1
.end annotation


# instance fields
.field private bRY:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Lcom/mimikko/mimikkoui/information_feature/function/news/NewsDetailActivity;",
            ">;"
        }
    .end annotation

    .annotation build Ldef/ckb;
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 58
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(Lcom/mimikko/mimikkoui/information_feature/function/news/NewsDetailActivity;)V
    .locals 1
    .param p1    # Lcom/mimikko/mimikkoui/information_feature/function/news/NewsDetailActivity;
        .annotation build Ldef/cka;
        .end annotation
    .end param

    const-string v0, "activity"

    invoke-static {p1, v0}, Ldef/bzs;->j(Ljava/lang/Object;Ljava/lang/String;)V

    .line 62
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/information_feature/function/news/NewsDetailActivity$b;-><init>()V

    .line 63
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/function/news/NewsDetailActivity$b;->bRY:Ljava/lang/ref/WeakReference;

    return-void
.end method


# virtual methods
.method public final a(Ljava/lang/ref/WeakReference;)V
    .locals 0
    .param p1    # Ljava/lang/ref/WeakReference;
        .annotation build Ldef/ckb;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/ref/WeakReference<",
            "Lcom/mimikko/mimikkoui/information_feature/function/news/NewsDetailActivity;",
            ">;)V"
        }
    .end annotation

    .line 60
    iput-object p1, p0, Lcom/mimikko/mimikkoui/information_feature/function/news/NewsDetailActivity$b;->bRY:Ljava/lang/ref/WeakReference;

    return-void
.end method

.method public final ahm()Ljava/lang/ref/WeakReference;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/lang/ref/WeakReference<",
            "Lcom/mimikko/mimikkoui/information_feature/function/news/NewsDetailActivity;",
            ">;"
        }
    .end annotation

    .annotation build Ldef/ckb;
    .end annotation

    .line 60
    iget-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/function/news/NewsDetailActivity$b;->bRY:Ljava/lang/ref/WeakReference;

    return-object v0
.end method

.method public final share(Ljava/lang/String;)V
    .locals 1
    .param p1    # Ljava/lang/String;
        .annotation build Ldef/ckb;
        .end annotation
    .end param
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 69
    iget-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/function/news/NewsDetailActivity$b;->bRY:Ljava/lang/ref/WeakReference;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mimikko/mimikkoui/information_feature/function/news/NewsDetailActivity;

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    if-eqz v0, :cond_2

    if-nez p1, :cond_1

    goto :goto_1

    :cond_1
    return-void

    :cond_2
    :goto_1
    return-void
.end method
