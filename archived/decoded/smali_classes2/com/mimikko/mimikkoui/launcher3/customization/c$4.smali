.class Lcom/mimikko/mimikkoui/launcher3/customization/c$4;
.super Ljava/lang/Object;
.source "MimikkoLauncherPresenter.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mimikko/mimikkoui/launcher3/customization/c;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic clb:Lcom/mimikko/mimikkoui/launcher3/customization/c;


# direct methods
.method constructor <init>(Lcom/mimikko/mimikkoui/launcher3/customization/c;)V
    .locals 0

    .line 463
    iput-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/c$4;->clb:Lcom/mimikko/mimikkoui/launcher3/customization/c;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    const-string v0, "MimikkoLauncherPresente"

    const-string v1, "mStartRun..."

    .line 466
    invoke-static {v0, v1}, Ldef/bjm;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 468
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/c$4;->clb:Lcom/mimikko/mimikkoui/launcher3/customization/c;

    invoke-static {v0}, Lcom/mimikko/mimikkoui/launcher3/customization/c;->c(Lcom/mimikko/mimikkoui/launcher3/customization/c;)V

    .line 470
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/c$4;->clb:Lcom/mimikko/mimikkoui/launcher3/customization/c;

    invoke-static {v0}, Lcom/mimikko/mimikkoui/launcher3/customization/c;->b(Lcom/mimikko/mimikkoui/launcher3/customization/c;)Ldef/azf;

    move-result-object v0

    invoke-virtual {v0}, Ldef/azf;->aiS()V

    .line 472
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/c$4;->clb:Lcom/mimikko/mimikkoui/launcher3/customization/c;

    invoke-static {v0}, Lcom/mimikko/mimikkoui/launcher3/customization/c;->d(Lcom/mimikko/mimikkoui/launcher3/customization/c;)Lcom/mimikko/launcher_settings_service/ISetDefLauncherDialogService;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/c$4;->clb:Lcom/mimikko/mimikkoui/launcher3/customization/c;

    invoke-static {v0}, Lcom/mimikko/mimikkoui/launcher3/customization/c;->a(Lcom/mimikko/mimikkoui/launcher3/customization/c;)Lcom/mimikko/mimikkoui/launcher3/customization/a;

    move-result-object v0

    invoke-interface {v0}, Lcom/mimikko/mimikkoui/launcher3/customization/a;->getActivity()Landroid/app/Activity;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/Activity;->isDestroyed()Z

    move-result v0

    if-nez v0, :cond_0

    .line 473
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/c$4;->clb:Lcom/mimikko/mimikkoui/launcher3/customization/c;

    invoke-static {v0}, Lcom/mimikko/mimikkoui/launcher3/customization/c;->d(Lcom/mimikko/mimikkoui/launcher3/customization/c;)Lcom/mimikko/launcher_settings_service/ISetDefLauncherDialogService;

    move-result-object v0

    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/c$4;->clb:Lcom/mimikko/mimikkoui/launcher3/customization/c;

    invoke-static {v1}, Lcom/mimikko/mimikkoui/launcher3/customization/c;->e(Lcom/mimikko/mimikkoui/launcher3/customization/c;)Landroid/content/Context;

    move-result-object v1

    invoke-interface {v0, v1}, Lcom/mimikko/launcher_settings_service/ISetDefLauncherDialogService;->checkIsNeedShowDialog(Landroid/content/Context;)V

    .line 477
    :cond_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/c$4;->clb:Lcom/mimikko/mimikkoui/launcher3/customization/c;

    invoke-static {v0}, Lcom/mimikko/mimikkoui/launcher3/customization/c;->a(Lcom/mimikko/mimikkoui/launcher3/customization/c;)Lcom/mimikko/mimikkoui/launcher3/customization/a;

    move-result-object v0

    invoke-interface {v0}, Lcom/mimikko/mimikkoui/launcher3/customization/a;->jy()Lcom/android/launcher3/LauncherModel;

    move-result-object v0

    check-cast v0, Lcom/mimikko/mimikkoui/launcher3/customization/model/MimikkoLauncherModel;

    .line 478
    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/launcher3/customization/model/MimikkoLauncherModel;->alx()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 479
    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/c$4;->clb:Lcom/mimikko/mimikkoui/launcher3/customization/c;

    invoke-static {v1}, Lcom/mimikko/mimikkoui/launcher3/customization/c;->a(Lcom/mimikko/mimikkoui/launcher3/customization/c;)Lcom/mimikko/mimikkoui/launcher3/customization/a;

    move-result-object v1

    invoke-interface {v1}, Lcom/mimikko/mimikkoui/launcher3/customization/a;->aiv()V

    const/4 v1, 0x0

    .line 480
    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/launcher3/customization/model/MimikkoLauncherModel;->dS(Z)V

    .line 483
    :cond_1
    invoke-static {}, Ldef/bfq;->atz()Ldef/bfq;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ldef/bfq;->jL(I)V

    .line 489
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/c$4;->clb:Lcom/mimikko/mimikkoui/launcher3/customization/c;

    invoke-static {v0}, Lcom/mimikko/mimikkoui/launcher3/customization/c;->f(Lcom/mimikko/mimikkoui/launcher3/customization/c;)V

    .line 492
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/c$4;->clb:Lcom/mimikko/mimikkoui/launcher3/customization/c;

    invoke-static {v0}, Lcom/mimikko/mimikkoui/launcher3/customization/c;->g(Lcom/mimikko/mimikkoui/launcher3/customization/c;)Lcom/mimikko/mimikkoui/user_service/IOutUserService;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 493
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/c$4;->clb:Lcom/mimikko/mimikkoui/launcher3/customization/c;

    invoke-static {v0}, Lcom/mimikko/mimikkoui/launcher3/customization/c;->g(Lcom/mimikko/mimikkoui/launcher3/customization/c;)Lcom/mimikko/mimikkoui/user_service/IOutUserService;

    move-result-object v0

    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/c$4;->clb:Lcom/mimikko/mimikkoui/launcher3/customization/c;

    invoke-static {v1}, Lcom/mimikko/mimikkoui/launcher3/customization/c;->e(Lcom/mimikko/mimikkoui/launcher3/customization/c;)Landroid/content/Context;

    move-result-object v1

    invoke-interface {v0, v1}, Lcom/mimikko/mimikkoui/user_service/IOutUserService;->checkVipStatus(Landroid/content/Context;)V

    :cond_2
    return-void
.end method
