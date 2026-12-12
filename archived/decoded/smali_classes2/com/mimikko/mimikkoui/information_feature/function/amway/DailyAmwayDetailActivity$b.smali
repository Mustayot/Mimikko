.class public final Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayDetailActivity$b;
.super Ljava/lang/Object;
.source "DailyAmwayDetailActivity.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayDetailActivity;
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
        "\u0000(\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u0006\u0018\u00002\u00020\u0001B\u000f\u0008\u0016\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0002\u0010\u0004B\u0005\u00a2\u0006\u0002\u0010\u0005J\u0012\u0010\u000c\u001a\u00020\r2\u0008\u0010\u000e\u001a\u0004\u0018\u00010\u000fH\u0007J\n\u0010\u0010\u001a\u0004\u0018\u00010\u000fH\u0007J\u0008\u0010\u0011\u001a\u00020\rH\u0007J\u0012\u0010\u0012\u001a\u00020\r2\u0008\u0010\u0013\u001a\u0004\u0018\u00010\u000fH\u0007J\u0008\u0010\u0014\u001a\u00020\rH\u0007R\"\u0010\u0006\u001a\n\u0012\u0004\u0012\u00020\u0003\u0018\u00010\u0007X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0008\u0010\t\"\u0004\u0008\n\u0010\u000b\u00a8\u0006\u0015"
    }
    aMD = {
        "Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayDetailActivity$JsMethod;",
        "",
        "dailyAmwayDetailActivity",
        "Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayDetailActivity;",
        "(Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayDetailActivity;)V",
        "()V",
        "mActivity",
        "Ljava/lang/ref/WeakReference;",
        "getMActivity",
        "()Ljava/lang/ref/WeakReference;",
        "setMActivity",
        "(Ljava/lang/ref/WeakReference;)V",
        "downloadPicture",
        "",
        "url",
        "",
        "getSystemBarHeight",
        "hiddenToolBar",
        "share",
        "jsonShareInfo",
        "showToolBar",
        "information_feature_release"
    }
    k = 0x1
.end annotation


# instance fields
.field private bRY:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayDetailActivity;",
            ">;"
        }
    .end annotation

    .annotation build Ldef/ckb;
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 113
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayDetailActivity;)V
    .locals 1
    .param p1    # Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayDetailActivity;
        .annotation build Ldef/cka;
        .end annotation
    .end param

    const-string v0, "dailyAmwayDetailActivity"

    invoke-static {p1, v0}, Ldef/bzs;->j(Ljava/lang/Object;Ljava/lang/String;)V

    .line 117
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayDetailActivity$b;-><init>()V

    .line 118
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayDetailActivity$b;->bRY:Ljava/lang/ref/WeakReference;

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
            "Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayDetailActivity;",
            ">;)V"
        }
    .end annotation

    .line 115
    iput-object p1, p0, Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayDetailActivity$b;->bRY:Ljava/lang/ref/WeakReference;

    return-void
.end method

.method public final ahm()Ljava/lang/ref/WeakReference;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/lang/ref/WeakReference<",
            "Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayDetailActivity;",
            ">;"
        }
    .end annotation

    .annotation build Ldef/ckb;
    .end annotation

    .line 115
    iget-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayDetailActivity$b;->bRY:Ljava/lang/ref/WeakReference;

    return-object v0
.end method

.method public final downloadPicture(Ljava/lang/String;)V
    .locals 3
    .param p1    # Ljava/lang/String;
        .annotation build Ldef/ckb;
        .end annotation
    .end param
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    const-string v0, "DailyAmwayDetail"

    .line 148
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "downloadPicture url="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-nez p1, :cond_0

    invoke-static {}, Ldef/bzs;->aPe()V

    :cond_0
    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ldef/bjm;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 149
    iget-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayDetailActivity$b;->bRY:Ljava/lang/ref/WeakReference;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayDetailActivity;

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    if-eqz v0, :cond_2

    .line 153
    new-instance v1, Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayDetailActivity$b$a;

    invoke-direct {v1, v0, p1}, Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayDetailActivity$b$a;-><init>(Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayDetailActivity;Ljava/lang/String;)V

    check-cast v1, Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayDetailActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void

    :cond_2
    return-void
.end method

.method public final getSystemBarHeight()Ljava/lang/String;
    .locals 7
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .annotation build Ldef/ckb;
    .end annotation

    .line 123
    iget-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayDetailActivity$b;->bRY:Ljava/lang/ref/WeakReference;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayDetailActivity;

    goto :goto_0

    :cond_0
    move-object v0, v1

    :goto_0
    if-eqz v0, :cond_1

    .line 126
    check-cast v0, Landroid/content/Context;

    invoke-static {v0}, Ldef/bhm;->fn(Landroid/content/Context;)I

    move-result v1

    .line 127
    invoke-static {v0}, Ldef/bhm;->gu(Landroid/content/Context;)I

    move-result v2

    .line 128
    new-instance v3, Ljava/util/LinkedHashMap;

    invoke-direct {v3}, Ljava/util/LinkedHashMap;-><init>()V

    check-cast v3, Ljava/util/Map;

    const-string v4, "padding-top"

    .line 129
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, ""

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    int-to-float v1, v1

    invoke-static {v0, v1}, Ldef/bgt;->g(Landroid/content/Context;F)I

    move-result v1

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "px"

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v3, v4, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "line-height"

    .line 130
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, ""

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    int-to-float v2, v2

    invoke-static {v0, v2}, Ldef/bgt;->g(Landroid/content/Context;F)I

    move-result v0

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, "px"

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v3, v1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 131
    new-instance v0, Lcom/google/gson/e;

    invoke-direct {v0}, Lcom/google/gson/e;-><init>()V

    invoke-virtual {v0, v3}, Lcom/google/gson/e;->W(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "DailyAmwayDetail"

    .line 132
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "getSystemBarHeight="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Ldef/bjm;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-object v0

    :cond_1
    return-object v1
.end method

.method public final hiddenToolBar()V
    .locals 3
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    const-string v0, "DailyAmwayDetail"

    const-string v1, "in hiddenToolBar"

    .line 160
    invoke-static {v0, v1}, Ldef/bjm;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 161
    new-instance v0, Ldef/caq$h;

    invoke-direct {v0}, Ldef/caq$h;-><init>()V

    iget-object v1, p0, Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayDetailActivity$b;->bRY:Ljava/lang/ref/WeakReference;

    if-eqz v1, :cond_1

    invoke-virtual {v1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayDetailActivity;

    if-eqz v1, :cond_1

    iput-object v1, v0, Ldef/caq$h;->element:Ljava/lang/Object;

    .line 162
    iget-object v1, v0, Ldef/caq$h;->element:Ljava/lang/Object;

    check-cast v1, Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayDetailActivity;

    if-eqz v1, :cond_0

    new-instance v2, Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayDetailActivity$b$b;

    invoke-direct {v2, v0}, Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayDetailActivity$b$b;-><init>(Ldef/caq$h;)V

    check-cast v2, Ljava/lang/Runnable;

    invoke-virtual {v1, v2}, Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayDetailActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    :cond_0
    return-void

    :cond_1
    return-void
.end method

.method public final share(Ljava/lang/String;)V
    .locals 3
    .param p1    # Ljava/lang/String;
        .annotation build Ldef/ckb;
        .end annotation
    .end param
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    const-string v0, "DailyAmwayDetail"

    .line 138
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "share jsonShareInfo="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ldef/bjm;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 139
    iget-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayDetailActivity$b;->bRY:Ljava/lang/ref/WeakReference;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayDetailActivity;

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    if-eqz v0, :cond_2

    if-nez p1, :cond_1

    goto :goto_1

    .line 143
    :cond_1
    sget-object v1, Lcom/mimikko/mimikkoui/information_feature/d;->chQ:Lcom/mimikko/mimikkoui/information_feature/d;

    check-cast v0, Landroid/content/Context;

    invoke-virtual {v1, p1, v0}, Lcom/mimikko/mimikkoui/information_feature/d;->c(Ljava/lang/String;Landroid/content/Context;)V

    return-void

    :cond_2
    :goto_1
    return-void
.end method

.method public final showToolBar()V
    .locals 3
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    const-string v0, "DailyAmwayDetail"

    const-string v1, "in showToolBar"

    .line 169
    invoke-static {v0, v1}, Ldef/bjm;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 170
    new-instance v0, Ldef/caq$h;

    invoke-direct {v0}, Ldef/caq$h;-><init>()V

    iget-object v1, p0, Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayDetailActivity$b;->bRY:Ljava/lang/ref/WeakReference;

    if-eqz v1, :cond_1

    invoke-virtual {v1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayDetailActivity;

    if-eqz v1, :cond_1

    iput-object v1, v0, Ldef/caq$h;->element:Ljava/lang/Object;

    .line 171
    iget-object v1, v0, Ldef/caq$h;->element:Ljava/lang/Object;

    check-cast v1, Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayDetailActivity;

    if-eqz v1, :cond_0

    new-instance v2, Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayDetailActivity$b$c;

    invoke-direct {v2, v0}, Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayDetailActivity$b$c;-><init>(Ldef/caq$h;)V

    check-cast v2, Ljava/lang/Runnable;

    invoke-virtual {v1, v2}, Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayDetailActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    :cond_0
    return-void

    :cond_1
    return-void
.end method
