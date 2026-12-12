.class public Lcom/mimikko/mimikkoui/launcher3/MimikkoStartActivity;
.super Landroid/app/Activity;
.source "MimikkoStartActivity.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "MimikkoStartActivity"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 22
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    return-void
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .locals 1
    .param p1    # Landroid/os/Bundle;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    .line 27
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    const-string p1, "MimikkoStartActivity"

    const-string v0, "onCreate in startLauncher"

    .line 28
    invoke-static {p1, v0}, Ldef/bjm;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 30
    invoke-static {p0}, Ldef/avq;->df(Landroid/content/Context;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 31
    invoke-static {}, Lcom/mimikko/mimikkoui/desktopresolver/b;->aal()Lcom/mimikko/mimikkoui/desktopresolver/b;

    move-result-object p1

    invoke-virtual {p1, p0}, Lcom/mimikko/mimikkoui/desktopresolver/b;->cD(Landroid/content/Context;)Z

    move-result p1

    if-nez p1, :cond_0

    const-string p1, "MimikkoStartActivity"

    const-string v0, "onCreate start new task launcher"

    .line 33
    invoke-static {p1, v0}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 34
    new-instance p1, Landroid/content/Intent;

    const-class v0, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;

    invoke-direct {p1, p0, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v0, "android.intent.action.MAIN"

    .line 35
    invoke-virtual {p1, v0}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    const/high16 v0, 0x10000000

    .line 36
    invoke-virtual {p1, v0}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 37
    invoke-static {p0, p1}, Lcom/mimikko/common/utils/b;->h(Landroid/content/Context;Landroid/content/Intent;)V

    goto :goto_0

    .line 39
    :cond_0
    invoke-static {p0}, Lcom/mimikko/common/utils/b;->cq(Landroid/content/Context;)V

    .line 41
    :goto_0
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/MimikkoStartActivity;->finishAffinity()V

    const-string p1, "MimikkoStartActivity"

    const-string v0, "onCreate end startLauncher"

    .line 42
    invoke-static {p1, v0}, Ldef/bjm;->i(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
