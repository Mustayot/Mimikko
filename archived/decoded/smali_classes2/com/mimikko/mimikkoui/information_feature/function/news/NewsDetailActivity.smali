.class public final Lcom/mimikko/mimikkoui/information_feature/function/news/NewsDetailActivity;
.super Lcom/mimikko/mimikkoui/web_library/web/BaseWebViewActivity;
.source "NewsDetailActivity.kt"

# interfaces
.implements Lcom/mimikko/mimikkoui/web_library/web/BaseWebViewActivity$c;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mimikko/mimikkoui/information_feature/function/news/NewsDetailActivity$b;,
        Lcom/mimikko/mimikkoui/information_feature/function/news/NewsDetailActivity$a;
    }
.end annotation

.annotation build Ldef/ff;
    path = "/information/detail"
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
        "\u0000 \n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u000e\n\u0002\u0008\u0005\n\u0002\u0010\u0002\n\u0002\u0008\u0007\u0008\u0007\u0018\u0000 \u00102\u00020\u00012\u00020\u0002:\u0002\u0010\u0011B\u0005\u00a2\u0006\u0002\u0010\u0003J\u0008\u0010\n\u001a\u00020\u000bH\u0016J\u0012\u0010\u000c\u001a\u00020\u000b2\u0008\u0010\r\u001a\u0004\u0018\u00010\u0005H\u0016J\u000e\u0010\u000e\u001a\u00020\u000b2\u0006\u0010\u000f\u001a\u00020\u0005R\u001c\u0010\u0004\u001a\u0004\u0018\u00010\u0005X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0006\u0010\u0007\"\u0004\u0008\u0008\u0010\t\u00a8\u0006\u0012"
    }
    aMD = {
        "Lcom/mimikko/mimikkoui/information_feature/function/news/NewsDetailActivity;",
        "Lcom/mimikko/mimikkoui/web_library/web/BaseWebViewActivity;",
        "Lcom/mimikko/mimikkoui/web_library/web/BaseWebViewActivity$ValueCallbackListener;",
        "()V",
        "newsId",
        "",
        "getNewsId",
        "()Ljava/lang/String;",
        "setNewsId",
        "(Ljava/lang/String;)V",
        "onInitView",
        "",
        "onResult",
        "answer",
        "shareNewsDetail",
        "jsonShareInfo",
        "Companion",
        "JsMethod",
        "information_feature_release"
    }
    k = 0x1
.end annotation


# static fields
.field public static final TAG:Ljava/lang/String; = "NewsDetail"
    .annotation build Ldef/cka;
    .end annotation
.end field

.field public static final ciW:Lcom/mimikko/mimikkoui/information_feature/function/news/NewsDetailActivity$a;


# instance fields
.field private newsId:Ljava/lang/String;
    .annotation build Ldef/ckb;
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/mimikko/mimikkoui/information_feature/function/news/NewsDetailActivity$a;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/mimikko/mimikkoui/information_feature/function/news/NewsDetailActivity$a;-><init>(Ldef/bzf;)V

    sput-object v0, Lcom/mimikko/mimikkoui/information_feature/function/news/NewsDetailActivity;->ciW:Lcom/mimikko/mimikkoui/information_feature/function/news/NewsDetailActivity$a;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 18
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/web_library/web/BaseWebViewActivity;-><init>()V

    return-void
.end method


# virtual methods
.method public abY()V
    .locals 3

    .line 29
    invoke-static {}, Ldef/atr;->XL()Ldef/atr;

    move-result-object v0

    invoke-virtual {v0, p0}, Ldef/atr;->inject(Ljava/lang/Object;)V

    .line 30
    invoke-super {p0}, Lcom/mimikko/mimikkoui/web_library/web/BaseWebViewActivity;->abY()V

    const/4 v0, 0x1

    .line 31
    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/information_feature/function/news/NewsDetailActivity;->eP(Z)V

    .line 32
    sget v0, Lcom/mimikko/mimikkoui/information_feature/c$h;->ic_btn_share_20dp:I

    new-instance v1, Lcom/mimikko/mimikkoui/information_feature/function/news/NewsDetailActivity$c;

    invoke-direct {v1, p0}, Lcom/mimikko/mimikkoui/information_feature/function/news/NewsDetailActivity$c;-><init>(Lcom/mimikko/mimikkoui/information_feature/function/news/NewsDetailActivity;)V

    check-cast v1, Landroid/view/View$OnClickListener;

    invoke-virtual {p0, v0, v1}, Lcom/mimikko/mimikkoui/information_feature/function/news/NewsDetailActivity;->c(ILandroid/view/View$OnClickListener;)V

    .line 35
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/information_feature/function/news/NewsDetailActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    if-eqz v0, :cond_0

    const-string v1, "key_newsid"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    iput-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/function/news/NewsDetailActivity;->newsId:Ljava/lang/String;

    .line 36
    iget-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/function/news/NewsDetailActivity;->newsId:Ljava/lang/String;

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 37
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/information_feature/function/news/NewsDetailActivity;->finish()V

    return-void

    .line 40
    :cond_1
    new-instance v0, Lcom/mimikko/mimikkoui/information_feature/function/news/NewsDetailActivity$b;

    invoke-direct {v0, p0}, Lcom/mimikko/mimikkoui/information_feature/function/news/NewsDetailActivity$b;-><init>(Lcom/mimikko/mimikkoui/information_feature/function/news/NewsDetailActivity;)V

    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/information_feature/function/news/NewsDetailActivity;->aW(Ljava/lang/Object;)V

    .line 41
    move-object v0, p0

    check-cast v0, Lcom/mimikko/mimikkoui/web_library/web/BaseWebViewActivity$c;

    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/information_feature/function/news/NewsDetailActivity;->a(Lcom/mimikko/mimikkoui/web_library/web/BaseWebViewActivity$c;)V

    const-string v0, "NewsDetail"

    .line 42
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "newsId="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/mimikko/mimikkoui/information_feature/function/news/NewsDetailActivity;->newsId:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ldef/bjm;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 43
    sget-object v0, Lcom/mimikko/mimikkoui/information_feature/d;->chQ:Lcom/mimikko/mimikkoui/information_feature/d;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/information_feature/function/news/NewsDetailActivity;->newsId:Ljava/lang/String;

    if-nez v1, :cond_2

    invoke-static {}, Ldef/bzs;->aPe()V

    :cond_2
    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lcom/mimikko/mimikkoui/information_feature/d;->j(Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/information_feature/function/news/NewsDetailActivity;->loadUrl(Ljava/lang/String;)V

    return-void
.end method

.method public final getNewsId()Ljava/lang/String;
    .locals 1
    .annotation build Ldef/ckb;
    .end annotation

    .line 22
    iget-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/function/news/NewsDetailActivity;->newsId:Ljava/lang/String;

    return-object v0
.end method

.method public final gl(Ljava/lang/String;)V
    .locals 2
    .param p1    # Ljava/lang/String;
        .annotation build Ldef/cka;
        .end annotation
    .end param

    const-string v0, "jsonShareInfo"

    invoke-static {p1, v0}, Ldef/bzs;->j(Ljava/lang/Object;Ljava/lang/String;)V

    .line 54
    sget-object v0, Lcom/mimikko/mimikkoui/information_feature/d;->chQ:Lcom/mimikko/mimikkoui/information_feature/d;

    move-object v1, p0

    check-cast v1, Landroid/content/Context;

    invoke-virtual {v0, p1, v1}, Lcom/mimikko/mimikkoui/information_feature/d;->d(Ljava/lang/String;Landroid/content/Context;)V

    return-void
.end method

.method public onResult(Ljava/lang/String;)V
    .locals 2
    .param p1    # Ljava/lang/String;
        .annotation build Ldef/ckb;
        .end annotation
    .end param

    .line 47
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "NewsDetail share jsonShareInfo="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/information_feature/function/news/NewsDetailActivity;->log(Ljava/lang/String;)V

    if-eqz p1, :cond_0

    .line 49
    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/information_feature/function/news/NewsDetailActivity;->gl(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public final setNewsId(Ljava/lang/String;)V
    .locals 0
    .param p1    # Ljava/lang/String;
        .annotation build Ldef/ckb;
        .end annotation
    .end param

    .line 22
    iput-object p1, p0, Lcom/mimikko/mimikkoui/information_feature/function/news/NewsDetailActivity;->newsId:Ljava/lang/String;

    return-void
.end method
