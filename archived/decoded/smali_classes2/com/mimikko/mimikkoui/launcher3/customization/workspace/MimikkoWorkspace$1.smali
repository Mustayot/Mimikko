.class Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace$1;
.super Ljava/lang/Object;
.source "MimikkoWorkspace.java"

# interfaces
.implements Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoCellLayout$a;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace;->f(JI)Lcom/android/launcher3/CellLayout;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic cua:Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace;


# direct methods
.method constructor <init>(Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace;)V
    .locals 0

    .line 524
    iput-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace$1;->cua:Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public amo()V
    .locals 1

    .line 527
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace$1;->cua:Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace;->mT()J

    .line 528
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace$1;->cua:Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace;

    invoke-static {v0}, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace;->a(Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace;)Lcom/android/launcher3/Launcher;

    move-result-object v0

    invoke-static {v0}, Ldef/azo;->J(Landroid/app/Activity;)V

    return-void
.end method

.method public amp()V
    .locals 5

    .line 533
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace$1;->cua:Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace;->amu()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "MimikkoWorkspace"

    const-string v1, "onClickNewServantScreen"

    .line 534
    invoke-static {v0, v1}, Ldef/bjm;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 537
    :cond_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace$1;->cua:Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace$1;->cua:Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace;

    .line 538
    invoke-virtual {v1}, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace;->getChildCount()I

    move-result v1

    const/4 v2, 0x1

    sub-int/2addr v1, v2

    const-wide/16 v3, 0x3e8

    .line 537
    invoke-virtual {v0, v2, v3, v4, v1}, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace;->a(ZJI)Lcom/android/launcher3/CellLayout;

    move-result-object v0

    .line 539
    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace$1;->cua:Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace;

    invoke-static {v1}, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace;->b(Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace;)Lcom/android/launcher3/Launcher;

    move-result-object v1

    check-cast v1, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;

    invoke-virtual {v1, v0, v3, v4}, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;->b(Lcom/android/launcher3/CellLayout;J)V

    .line 541
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace$1;->cua:Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace;

    invoke-static {v0}, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace;->c(Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace;)Lcom/android/launcher3/Launcher;

    move-result-object v0

    invoke-virtual {v0, v2}, Lcom/android/launcher3/Launcher;->ac(Z)Z

    .line 542
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace$1;->cua:Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace;

    invoke-static {v0}, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace;->d(Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace;)Lcom/android/launcher3/Launcher;

    move-result-object v0

    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace$1;->cua:Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace;

    invoke-static {v1}, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace;->e(Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace;)Ljava/util/ArrayList;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/android/launcher3/LauncherModel;->a(Landroid/content/Context;Ljava/util/ArrayList;)V

    return-void
.end method
