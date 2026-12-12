.class public abstract Lcom/android/launcher3/BaseActivity;
.super Landroid/app/Activity;
.source "BaseActivity.java"


# instance fields
.field protected ri:Lcom/android/launcher3/k;

.field protected rj:Ldef/he;

.field protected rk:Lcom/android/launcher3/util/aa;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 29
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    return-void
.end method

.method public static K(Landroid/content/Context;)Lcom/android/launcher3/BaseActivity;
    .locals 1

    .line 56
    instance-of v0, p0, Lcom/android/launcher3/BaseActivity;

    if-eqz v0, :cond_0

    .line 57
    check-cast p0, Lcom/android/launcher3/BaseActivity;

    return-object p0

    .line 59
    :cond_0
    check-cast p0, Landroid/content/ContextWrapper;

    invoke-virtual {p0}, Landroid/content/ContextWrapper;->getBaseContext()Landroid/content/Context;

    move-result-object p0

    check-cast p0, Lcom/android/launcher3/BaseActivity;

    return-object p0
.end method


# virtual methods
.method public gT()Lcom/android/launcher3/k;
    .locals 1

    .line 36
    iget-object v0, p0, Lcom/android/launcher3/BaseActivity;->ri:Lcom/android/launcher3/k;

    return-object v0
.end method

.method public gU()Landroid/view/View$AccessibilityDelegate;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method public final gV()Ldef/he;
    .locals 2

    .line 44
    iget-object v0, p0, Lcom/android/launcher3/BaseActivity;->rj:Ldef/he;

    if-nez v0, :cond_0

    .line 45
    iget-object v0, p0, Lcom/android/launcher3/BaseActivity;->ri:Lcom/android/launcher3/k;

    iget-boolean v0, v0, Lcom/android/launcher3/k;->uY:Z

    .line 46
    invoke-virtual {p0}, Lcom/android/launcher3/BaseActivity;->gW()Z

    move-result v1

    .line 45
    invoke-static {p0, v0, v1}, Ldef/he;->a(Landroid/content/Context;ZZ)Ldef/he;

    move-result-object v0

    iput-object v0, p0, Lcom/android/launcher3/BaseActivity;->rj:Ldef/he;

    .line 48
    :cond_0
    iget-object v0, p0, Lcom/android/launcher3/BaseActivity;->rj:Ldef/he;

    return-object v0
.end method

.method public gW()Z
    .locals 1

    .line 52
    sget-boolean v0, Lcom/android/launcher3/bf;->Js:Z

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/android/launcher3/BaseActivity;->isInMultiWindowMode()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public gX()Lcom/android/launcher3/util/aa;
    .locals 2

    .line 63
    iget-object v0, p0, Lcom/android/launcher3/BaseActivity;->rk:Lcom/android/launcher3/util/aa;

    if-nez v0, :cond_0

    .line 64
    new-instance v0, Lcom/android/launcher3/util/aa;

    invoke-virtual {p0}, Lcom/android/launcher3/BaseActivity;->getWindow()Landroid/view/Window;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/android/launcher3/util/aa;-><init>(Landroid/view/Window;)V

    iput-object v0, p0, Lcom/android/launcher3/BaseActivity;->rk:Lcom/android/launcher3/util/aa;

    .line 66
    :cond_0
    iget-object v0, p0, Lcom/android/launcher3/BaseActivity;->rk:Lcom/android/launcher3/util/aa;

    return-object v0
.end method

.method public onActivityResult(IILandroid/content/Intent;)V
    .locals 0

    .line 83
    invoke-super {p0, p1, p2, p3}, Landroid/app/Activity;->onActivityResult(IILandroid/content/Intent;)V

    return-void
.end method

.method protected onPause()V
    .locals 1

    .line 71
    invoke-super {p0}, Landroid/app/Activity;->onPause()V

    .line 72
    invoke-static {}, Ldef/bfq;->atz()Ldef/bfq;

    move-result-object v0

    invoke-virtual {v0, p0}, Ldef/bfq;->onPause(Landroid/content/Context;)V

    return-void
.end method

.method protected onResume()V
    .locals 1

    .line 77
    invoke-super {p0}, Landroid/app/Activity;->onResume()V

    .line 78
    invoke-static {}, Ldef/bfq;->atz()Ldef/bfq;

    move-result-object v0

    invoke-virtual {v0, p0}, Ldef/bfq;->onResume(Landroid/content/Context;)V

    return-void
.end method
