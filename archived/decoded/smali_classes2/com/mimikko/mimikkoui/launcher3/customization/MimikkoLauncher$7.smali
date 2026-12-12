.class Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher$7;
.super Ljava/lang/Object;
.source "MimikkoLauncher.java"

# interfaces
.implements Ldef/azq;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;->aiD()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic ckL:Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;


# direct methods
.method constructor <init>(Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;)V
    .locals 0

    .line 1011
    iput-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher$7;->ckL:Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private synthetic aiG()V
    .locals 2

    const-string v0, "MimikkoLauncher"

    const-string v1, "onPosThemeChange..."

    .line 1020
    invoke-static {v0, v1}, Ldef/bjm;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 1021
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher$7;->ckL:Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;

    invoke-static {v0}, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;->g(Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;)Landroid/app/Dialog;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 1022
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher$7;->ckL:Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;

    invoke-static {v0}, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;->g(Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;)Landroid/app/Dialog;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V

    .line 1023
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher$7;->ckL:Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;->a(Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;Landroid/app/Dialog;)Landroid/app/Dialog;

    :cond_0
    const-string v0, "MimikkoLauncher"

    const-string v1, "onPosThemeChange...end"

    .line 1025
    invoke-static {v0, v1}, Ldef/bjm;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic lambda$jiUjVuSZPpsM1MrI0V1i7YQmHb8(Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher$7;)V
    .locals 0

    invoke-direct {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher$7;->aiG()V

    return-void
.end method


# virtual methods
.method public gM()V
    .locals 0

    return-void
.end method

.method public gN()V
    .locals 2

    .line 1019
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher$7;->ckL:Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;

    new-instance v1, Lcom/mimikko/mimikkoui/launcher3/customization/-$$Lambda$MimikkoLauncher$7$jiUjVuSZPpsM1MrI0V1i7YQmHb8;

    invoke-direct {v1, p0}, Lcom/mimikko/mimikkoui/launcher3/customization/-$$Lambda$MimikkoLauncher$7$jiUjVuSZPpsM1MrI0V1i7YQmHb8;-><init>(Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher$7;)V

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method
