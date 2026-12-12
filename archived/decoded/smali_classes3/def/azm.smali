.class public Ldef/azm;
.super Ljava/lang/Object;
.source "LauncherTaskUtils.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static k(Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;)Z
    .locals 1
    .param p0    # Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 16
    invoke-static {p0}, Ldef/azl;->E(Landroid/app/Activity;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 17
    invoke-static {p0}, Ldef/azo;->H(Landroid/app/Activity;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 18
    invoke-static {p0}, Ldef/azn;->G(Landroid/app/Activity;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 19
    invoke-static {p0}, Ldef/azk;->h(Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 20
    invoke-static {p0}, Ldef/azp;->M(Landroid/app/Activity;)Z

    move-result p0

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p0, 0x1

    :goto_1
    return p0
.end method
