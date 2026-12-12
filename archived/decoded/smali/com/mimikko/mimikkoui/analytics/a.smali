.class public Lcom/mimikko/mimikkoui/analytics/a;
.super Ljava/lang/Object;
.source "AnalyticsImpl.java"

# interfaces
.implements Ldef/bfs;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Ldef/bfr;)V
    .locals 1
    .param p1    # Ldef/bfr;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 49
    invoke-static {}, Lcom/mimikko/mimikkoui/analytics/bugly/a;->ZC()Lcom/mimikko/mimikkoui/analytics/bugly/a;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/mimikko/mimikkoui/analytics/bugly/a;->c(Ldef/bfr;)V

    return-void
.end method

.method public a(Ldef/bft;)V
    .locals 1
    .param p1    # Ldef/bft;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    .line 44
    invoke-static {}, Lcom/mimikko/mimikkoui/analytics/bugly/a;->ZC()Lcom/mimikko/mimikkoui/analytics/bugly/a;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/mimikko/mimikkoui/analytics/bugly/a;->b(Ldef/bft;)V

    return-void
.end method

.method public b(Ldef/bfr;)V
    .locals 1
    .param p1    # Ldef/bfr;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 54
    invoke-static {}, Lcom/mimikko/mimikkoui/analytics/bugly/a;->ZC()Lcom/mimikko/mimikkoui/analytics/bugly/a;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/mimikko/mimikkoui/analytics/bugly/a;->d(Ldef/bfr;)V

    return-void
.end method

.method public getChannel(Landroid/content/Context;)Ljava/lang/String;
    .locals 0
    .param p1    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 24
    invoke-static {p1}, Ldef/ami;->getChannel(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public jL(I)V
    .locals 1

    .line 39
    invoke-static {}, Lcom/mimikko/mimikkoui/analytics/bugly/a;->ZC()Lcom/mimikko/mimikkoui/analytics/bugly/a;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/mimikko/mimikkoui/analytics/bugly/a;->jL(I)V

    return-void
.end method

.method public onPause(Landroid/content/Context;)V
    .locals 0
    .param p1    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 34
    invoke-static {p1}, Lcom/umeng/analytics/MobclickAgent;->onPause(Landroid/content/Context;)V

    return-void
.end method

.method public onResume(Landroid/content/Context;)V
    .locals 0
    .param p1    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 29
    invoke-static {p1}, Lcom/umeng/analytics/MobclickAgent;->onResume(Landroid/content/Context;)V

    return-void
.end method
