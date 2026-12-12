.class Lcom/mimikko/mimikkoui/launcher3/customization/c$3;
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

    .line 455
    iput-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/c$3;->clb:Lcom/mimikko/mimikkoui/launcher3/customization/c;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    const-string v0, "MimikkoLauncherPresente"

    const-string v1, "mStopRun..."

    .line 458
    invoke-static {v0, v1}, Ldef/bjm;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 459
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/c$3;->clb:Lcom/mimikko/mimikkoui/launcher3/customization/c;

    invoke-static {v0}, Lcom/mimikko/mimikkoui/launcher3/customization/c;->b(Lcom/mimikko/mimikkoui/launcher3/customization/c;)Ldef/azf;

    move-result-object v0

    invoke-virtual {v0}, Ldef/azf;->aiT()V

    return-void
.end method
